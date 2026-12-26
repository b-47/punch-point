// Six-solenoid braille head: fires any set of dots, always with the same saved settings.
//
// One switch per solenoid (docs/build.md has the wiring):
//   GPIO -> 100 ohm -> MOSFET gate (IRLB8721 or IRLZ44N), 10 kohm from the gate to GND
//   supply + -> solenoid -> MOSFET drain, MOSFET source -> GND
//   1N4007 across each solenoid, stripe to supply +
//
// Serial at 115200, one command per line:
//   f 14          fire dots 1 and 4 once
//   r 20 500 14   fire dots 1 and 4 twenty times, one strike every 500 ms
//   t punch       emboss a word: each press of the BOOT button strikes the next letter
//   s             stop
//   set           show the settings
//   set pulse 25  change one setting. Settings stay after a reset.
//     pulse   ms    how long a coil stays on
//     apart   ms    wait between the dots of one cell; 0 fires them together
//     volts   V     the supply's voltage
//     coil    V     what the coils get on average while on; 12 for a 12 V coil
//     kick    ms    full supply voltage for this long at the start of a pulse
//     cool    C     how much warmer than the room a coil may get (an estimate, see below)
// With a 12 V supply, coil 12 means always full on and kick does nothing. With a 24 V supply, the
// MOSFET switches fast so that the coil gets 12 V on average.
// The BOOT button strikes the last cell again, or the next letter after "t".
// Every strike prints "strike,<count>,<dots>,<pulse>,<apart>,<volts>,<coil>,<kick>".

#include <Preferences.h>

// Dot 1 and dot 4 keep the pins of the test rig's two circuits. All six are free on ESP32 and
// ESP32-S3 boards and stay quiet while the board starts.
const int NUM = 6;
const int PIN[NUM] = {4, 16, 17, 13, 18, 21};   // dots 1 to 6
const int BUTTON = 0;

const uint32_t PWM_HZ = 2000;       // slow enough for a 1N4007
const int PWM_BITS = 8;
const uint32_t MAX_PULSE = 100;     // ms: by then the lever has long reached its stop
const uint32_t REST = 4;            // a coil rests at least 3 times as long as it was on

// Rough heat model of one solenoid: 6 ohm, 36 J to warm it by one degree, 15 minutes to cool down.
// It keeps a long run from softening the printed base. Nothing measures the real temperature.
const float OHM = 6.0, JOULE_PER_C = 36.0, COOL_S = 900.0;

struct Setting {
  const char *name, *unit;
  float value, low, high;
};
enum { PULSE, APART, VOLTS, COIL, KICK, COOL, SETTINGS };
Setting cfg[SETTINGS] = {
  {"pulse", "ms", 25, 2, (float)MAX_PULSE}, {"apart", "ms", 0, 0, 100}, {"volts", "V", 12, 5, 25},
  {"coil", "V", 12, 3, 13},                 {"kick", "ms", 0, 0, 15},   {"cool", "C", 25, 5, 60},
};

struct Coil {
  uint32_t freeAt = 0, seen = 0;    // ms
  float warm = 0;                   // C above the room, estimated
} coil[NUM];

Preferences store;
uint32_t strikes = 0;
uint8_t lastCell = 0b000001;        // bit 0 is dot 1
uint8_t runCell = 0;
uint32_t runLeft = 0, runEvery = 0, runNext = 0;
String letters;                      // what "t" still has to strike

// ------------------------------------------------------------------------------------ one strike
int dutyFor(float volts) {
  float part = volts / cfg[VOLTS].value;
  return lroundf((part < 1 ? part : 1) * ((1 << PWM_BITS) - 1));
}

float pulseHeat() {                 // degrees one pulse adds
  float kick = min(cfg[KICK].value, cfg[PULSE].value) / 1000, rest = cfg[PULSE].value / 1000 - kick;
  float vk = cfg[VOLTS].value, vh = min(cfg[COIL].value, cfg[VOLTS].value);
  return (vk * vk * kick + vh * vh * rest) / OHM / JOULE_PER_C;
}

void coolDown(Coil &c) {
  uint32_t now = millis();
  c.warm *= expf(-(float)(now - c.seen) / 1000 / COOL_S);
  c.seen = now;
}

// Waits until each of the cell's coils has rested and is cool enough. False if told to stop.
bool waitFor(uint8_t cell) {
  bool told = false;
  for (int i = 0; i < NUM; i++) {
    if (!(cell >> i & 1)) continue;
    while ((int32_t)(millis() - coil[i].freeAt) < 0) delay(1);
    for (coolDown(coil[i]); coil[i].warm + pulseHeat() > cfg[COOL].value; coolDown(coil[i])) {
      if (!told) Serial.printf("dot %d is too warm: waiting for it to cool. Send s to stop.\n", i + 1);
      told = true;
      delay(200);
      if (Serial.available()) return false;
    }
  }
  return true;
}

String dotsOf(uint8_t cell) {
  String s;
  for (int i = 0; i < NUM; i++)
    if (cell >> i & 1) s += i + 1;
  return s;
}

bool strike(uint8_t cell) {
  lastCell = cell;
  if (!waitFor(cell)) return false;
  const uint32_t pulse = lroundf(cfg[PULSE].value * 1000), apart = lroundf(cfg[APART].value * 1000);
  const uint32_t kick = cfg[COIL].value < cfg[VOLTS].value ? lroundf(cfg[KICK].value * 1000) : 0;
  const int full = dutyFor(cfg[VOLTS].value), hold = dutyFor(cfg[COIL].value);
  uint32_t begin[NUM];
  int8_t phase[NUM] = {0};          // 0 waiting, 1 kick, 2 hold, 3 off
  int left = 0;
  for (int i = 0; i < NUM; i++)
    if (cell >> i & 1) begin[i] = apart * left++;
  const uint32_t t0 = micros();
  while (left) {
    const uint32_t t = micros() - t0;
    for (int i = 0; i < NUM; i++) {
      if (!(cell >> i & 1) || t < begin[i]) continue;
      const uint32_t on = t - begin[i];
      if (phase[i] == 0) {
        ledcWrite(PIN[i], kick ? full : hold);
        phase[i] = kick ? 1 : 2;
      } else if (phase[i] == 1 && on >= min(kick, pulse)) {
        ledcWrite(PIN[i], hold);
        phase[i] = 2;
      } else if (phase[i] == 2 && on >= pulse) {
        ledcWrite(PIN[i], 0);
        phase[i] = 3;
        coil[i].freeAt = millis() + pulse * (REST - 1) / 1000;
        coil[i].warm += pulseHeat();
        left--;
      }
    }
  }
  Serial.printf("strike,%lu,%s,%g,%g,%g,%g,%g\n", (unsigned long)++strikes, dotsOf(cell).c_str(), cfg[PULSE].value,
                cfg[APART].value, cfg[VOLTS].value, cfg[COIL].value, cfg[KICK].value);
  return true;
}

// ----------------------------------------------------------------------------------------- letters
uint8_t cellOf(char c) {
  static const char *DOTS[26] = {"1",    "12",   "14",  "145", "15",   "124",  "1245", "125",  "24",
                                 "245",  "13",   "123", "134", "1345", "135",  "1234", "12345", "1235",
                                 "234",  "2345", "136", "1236", "2456", "1346", "13456", "1356"};
  uint8_t cell = 0;
  if (c >= 'a' && c <= 'z')
    for (const char *d = DOTS[c - 'a']; *d; d++) cell |= 1 << (*d - '1');
  return cell;
}

void announce() {
  if (letters.isEmpty()) {
    Serial.println("word done");
    return;
  }
  Serial.printf("next: %c, dots %s. Move the paper, then press BOOT.\n", letters[0], dotsOf(cellOf(letters[0])).c_str());
}

// ---------------------------------------------------------------------------------------- commands
bool readDots(const char *s, uint8_t &cell) {
  cell = 0;
  for (; *s; s++) {
    if (*s < '1' || *s > '0' + NUM) {
      Serial.println("dots are the digits 1 to 6, such as 14 for dots 1 and 4");
      return false;
    }
    cell |= 1 << (*s - '1');
  }
  return cell != 0;
}

void showSettings() {
  for (const Setting &s : cfg) Serial.printf("%-6s %g %s\n", s.name, s.value, s.unit);
  if (cfg[VOLTS].value > cfg[COIL].value)
    Serial.printf("coils get %d %% of full power after the kick\n", dutyFor(cfg[COIL].value) * 100 / dutyFor(cfg[VOLTS].value));
}

void change(const char *name, float value) {
  for (Setting &s : cfg) {
    if (strcmp(s.name, name)) continue;
    if (!(value >= s.low && value <= s.high)) {
      Serial.printf("%s must be %g to %g %s\n", s.name, s.low, s.high, s.unit);
      return;
    }
    s.value = value;
    store.putFloat(s.name, value);
    Serial.printf("%s is now %g %s, saved\n", s.name, s.value, s.unit);
    return;
  }
  Serial.println("settings: pulse, apart, volts, coil, kick, cool");
}

void handle(String line) {
  line.trim();
  line.toLowerCase();
  if (line.isEmpty()) return;
  char text[33];
  unsigned long n, every;
  float value;
  uint8_t cell;
  runLeft = 0;                       // any command ends a run
  if (sscanf(line.c_str(), "f %32s", text) == 1) {
    if (readDots(text, cell)) strike(cell);
  } else if (sscanf(line.c_str(), "r %lu %lu %32s", &n, &every, text) == 3) {
    if (!readDots(text, cell)) return;
    runCell = cell;
    runLeft = n;
    runEvery = every;
    runNext = millis();
  } else if (line.startsWith("t ")) {
    letters = "";
    for (char c : line.substring(2))
      if (cellOf(c)) letters += c;
    announce();
  } else if (line == "s") {
    letters = "";
    Serial.println("stopped");
  } else if (line == "set") {
    showSettings();
  } else if (sscanf(line.c_str(), "set %32s %f", text, &value) == 2) {
    change(text, value);
  } else {
    Serial.println("f <dots> | r <count> <every ms> <dots> | t <word> | s | set | set <name> <value>");
  }
}

void setup() {
  for (int p : PIN) {
    pinMode(p, OUTPUT);
    digitalWrite(p, LOW);
    ledcAttach(p, PWM_HZ, PWM_BITS);
    ledcWrite(p, 0);
  }
  pinMode(BUTTON, INPUT_PULLUP);
  Serial.begin(115200);
  store.begin("head");
  for (Setting &s : cfg) s.value = store.getFloat(s.name, s.value);
  Serial.println("\nbraille head ready");
  showSettings();
}

void loop() {
  if (Serial.available()) handle(Serial.readStringUntil('\n'));

  if (runLeft && (int32_t)(millis() - runNext) >= 0) {
    runNext += runEvery;
    runLeft = strike(runCell) ? runLeft - 1 : 0;
    if (!runLeft) Serial.println("run done");
  }

  // BOOT button, debounced
  static bool down = false;
  static uint32_t changed = 0;
  const bool now = digitalRead(BUTTON) == LOW;
  if (now != down && millis() - changed > 40) {
    changed = millis();
    down = now;
    if (!down) return;
    if (letters.isEmpty()) {
      strike(lastCell);
    } else if (strike(cellOf(letters[0]))) {
      letters.remove(0, 1);
      announce();
    }
  }
}
