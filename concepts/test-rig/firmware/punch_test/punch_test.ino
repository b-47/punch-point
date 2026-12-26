// Punch Point test rig: fire the solenoids with set pulse lengths.
//
// Wiring, once per solenoid (diagram: ../../media/circuit.svg):
//   GPIO -> 100 ohm -> MOSFET gate (IRLB8721 or IRLZ44N), 10 kohm gate to GND
//   +V -> solenoid -> MOSFET drain; MOSFET source -> GND
//   1N4007 across the solenoid, cathode (stripe) to +V
// One 1000 uF capacitor across the supply next to the solenoids, rated above
// the supply (25 V for 12 V, 35 V for 24 V), and the ESP32 GND tied to the supply GND.
// Solenoid 1 is on GPIO 4, solenoid 2 on GPIO 13. Those pins and the BOOT
// button (GPIO 0) are the same on ESP32 and ESP32-S3 boards.
//
// Serial at 115200, one command per line. [s] picks the solenoids and stays picked.
// It is one solenoid number, or several written together to fire them at once (12).
//   f 25            fire one 25 ms pulse
//   f 25 2          the same on solenoid 2
//   f 25 12         solenoids 1 and 2 together
//   r 20 25 500     20 pulses of 25 ms, one every 500 ms
//   w 5 40 5        sweep: each BOOT press fires the next length, 5, 10 ... 40 ms
//   p 50 5          drive: full power for the first 5 ms of each pulse, then on 50 % of the time
//   p 100           drive: full power for the whole pulse (the default)
//   s               stop a run or a sweep
// Outside a sweep, the BOOT button fires the last pulse length again.
// The drive setting survives a reset. Use p 50 for a 12 V solenoid on a 24 V supply:
// the MOSFET switches at 2 kHz, so the coil sees 12 V on average.
// Every pulse prints "pulse,<count>,<solenoids>,<ms>,<drive %>,<kick ms>",
// such as "pulse,12,1+2,25,50,5", so a session pastes straight into a sheet.

#include <Preferences.h>

const int SOL_PINS[] = {4, 13};
constexpr int NUM_SOL = sizeof(SOL_PINS) / sizeof(SOL_PINS[0]);
const int BTN_PIN = 0;
const uint32_t MAX_PULSE_MS = 100;  // past this the plunger has long seated; the coil only heats
const uint32_t DUTY_DIV = 4;        // a solenoid fires no sooner than 4x its last pulse: duty <= 25 %
const uint32_t PWM_HZ = 2000;       // slow enough for the 1N4007 to keep up
const uint8_t PWM_BITS = 8;
const uint32_t MIN_DRIVE_PCT = 20;
const char *HELP = "? f <ms> [s] | r <count> <ms> <period_ms> [s] | w <from> <to> <step> [s] | p <pct> [kick_ms] | s";

Preferences prefs;
uint32_t lastStart[NUM_SOL], lastLen[NUM_SOL];
uint32_t count = 0;
uint32_t sel = 1;                   // picked solenoids, bit 0 = solenoid 1
uint32_t pulseMs = 25;
uint32_t drivePct = 100, kickMs = 0;
uint32_t runLeft = 0, runPeriod = 0, nextAt = 0;
uint32_t sweepAt = 0, sweepTo = 0, sweepStep = 0;   // sweepStep 0 means no sweep

static uint32_t umax(uint32_t a, uint32_t b) { return a > b ? a : b; }
static uint32_t umin(uint32_t a, uint32_t b) { return a < b ? a : b; }

void writeAll(uint32_t mask, uint32_t pct) {
  uint32_t duty = pct * ((1u << PWM_BITS) - 1) / 100;
  for (int i = 0; i < NUM_SOL; i++)
    if (mask & (1u << i)) ledcWrite(SOL_PINS[i], duty);
}

void fire(uint32_t mask, uint32_t ms) {
  if (ms > MAX_PULSE_MS) ms = MAX_PULSE_MS;
  for (int i = 0; i < NUM_SOL; i++)
    if (mask & (1u << i))
      while (millis() - lastStart[i] < lastLen[i] * DUTY_DIV) delay(1);
  for (int i = 0; i < NUM_SOL; i++)
    if (mask & (1u << i)) {
      lastStart[i] = millis();
      lastLen[i] = ms;
    }
  uint32_t kick = drivePct < 100 ? umin(kickMs, ms) : 0;
  if (kick) {
    writeAll(mask, 100);
    delay(kick);
  }
  writeAll(mask, drivePct);
  delay(ms - kick);
  writeAll(mask, 0);

  char names[2 * NUM_SOL] = "";
  for (int i = 0, n = 0; i < NUM_SOL; i++)
    if (mask & (1u << i)) n += snprintf(names + n, sizeof(names) - n, n ? "+%d" : "%d", i + 1);
  Serial.printf("pulse,%lu,%s,%lu,%lu,%lu\n", (unsigned long)++count, names,
                (unsigned long)ms, (unsigned long)drivePct, (unsigned long)kick);
}

// Takes the solenoid argument of a command: 1, 2, or 12 for both.
bool pickSolenoids(unsigned long n) {
  uint32_t mask = 0;
  for (unsigned long rest = n; rest; rest /= 10) {
    unsigned long d = rest % 10;
    if (d < 1 || d > (unsigned long)NUM_SOL) {
      mask = 0;
      break;
    }
    mask |= 1u << (d - 1);
  }
  if (!mask) {
    Serial.printf("no solenoid %lu: use 1 to %d, or several together such as 12\n", n, NUM_SOL);
    return false;
  }
  sel = mask;
  return true;
}

void printDrive() {
  if (drivePct >= 100)
    Serial.println("drive: full power");
  else
    Serial.printf("drive: %lu %% at %lu Hz, after %lu ms at full power\n",
                  (unsigned long)drivePct, (unsigned long)PWM_HZ, (unsigned long)kickMs);
}

void handle(const String &line) {
  unsigned long a, b, c, d;
  int n;
  if ((n = sscanf(line.c_str(), "f %lu %lu", &a, &b)) >= 1) {
    if (n == 2 && !pickSolenoids(b)) return;
    pulseMs = a;
    fire(sel, pulseMs);
  } else if ((n = sscanf(line.c_str(), "r %lu %lu %lu %lu", &a, &b, &c, &d)) >= 3) {
    if (n == 4 && !pickSolenoids(d)) return;
    sweepStep = 0;
    pulseMs = b;
    runLeft = a;
    runPeriod = umax(c, b * DUTY_DIV);
    nextAt = millis();
  } else if ((n = sscanf(line.c_str(), "w %lu %lu %lu %lu", &a, &b, &c, &d)) >= 3) {
    if (n == 4 && !pickSolenoids(d)) return;
    if (c == 0 || b < a) {
      Serial.println("a sweep needs from <= to and a step above 0");
      return;
    }
    runLeft = 0;
    sweepAt = a;
    sweepTo = b;
    sweepStep = c;
    Serial.printf("sweep: press BOOT to fire %lu ms\n", (unsigned long)sweepAt);
  } else if ((n = sscanf(line.c_str(), "p %lu %lu", &a, &b)) >= 1) {
    if (a < MIN_DRIVE_PCT || a > 100) {
      Serial.printf("drive must be %lu to 100 %%\n", (unsigned long)MIN_DRIVE_PCT);
      return;
    }
    drivePct = a;
    kickMs = n == 2 ? b : 0;
    prefs.putUInt("pct", drivePct);
    prefs.putUInt("kick", kickMs);
    printDrive();
  } else if (line == "s") {
    runLeft = 0;
    sweepStep = 0;
    Serial.println("stopped");
  } else if (line.length()) {
    Serial.println(HELP);
  }
}

void pressed() {
  if (!sweepStep) {
    fire(sel, pulseMs);
    return;
  }
  pulseMs = sweepAt;
  fire(sel, pulseMs);
  sweepAt += sweepStep;
  if (sweepAt > sweepTo) {
    sweepStep = 0;
    Serial.println("sweep done");
  } else {
    Serial.printf("next: %lu ms\n", (unsigned long)sweepAt);
  }
}

void setup() {
  for (int i = 0; i < NUM_SOL; i++) {
    pinMode(SOL_PINS[i], OUTPUT);
    digitalWrite(SOL_PINS[i], LOW);
    ledcAttach(SOL_PINS[i], PWM_HZ, PWM_BITS);
    ledcWrite(SOL_PINS[i], 0);
  }
  pinMode(BTN_PIN, INPUT_PULLUP);
  prefs.begin("punch_test");
  drivePct = prefs.getUInt("pct", 100);
  kickMs = prefs.getUInt("kick", 0);
  Serial.begin(115200);
  Serial.println("punch_test ready");
  printDrive();
  Serial.println(HELP);
}

void loop() {
  if (Serial.available()) {
    String line = Serial.readStringUntil('\n');
    line.trim();
    handle(line);
  }

  if (runLeft && (int32_t)(millis() - nextAt) >= 0) {
    fire(sel, pulseMs);
    runLeft--;
    nextAt += runPeriod;
  }

  // BOOT button, debounced
  static bool wasDown = false;
  static uint32_t lastEdge = 0;
  bool down = digitalRead(BTN_PIN) == LOW;
  if (down != wasDown && millis() - lastEdge > 50) {
    lastEdge = millis();
    wasDown = down;
    if (down) pressed();
  }
}
