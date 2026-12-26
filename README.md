# Punch Point

A low-cost, portable braille embosser. This branch develops the head: six solenoids in a ring that strike one whole braille cell at a time.

![The head cut open during a strike. Two levers lift two steel pins, which press two dots up into the die above the paper.](docs/img/strike.gif)

**Status on December 26, 2026:** designed and checked on the computer. Nothing on this branch has been printed yet.

- [Build the head](docs/build.md)
- [Test the head](docs/tests.md)
- [How the head works](docs/design.md)
- [3D view](https://b-47.github.io/punch-point/viewer/)
- [Bill of materials](https://b-47.github.io/punch-point/bom/)

The last two pages show this design once the branch is part of `main`. Until then, open `viewer/index.html` in a browser.

## What is in each folder

| Folder | What it holds |
| --- | --- |
| `print` | Print files (STL). Each part lies the way it prints. |
| `cad` | The model in Python, with its checks. Every size is in `cad/params.py`. |
| `firmware/head` | The code for the ESP32 board. |
| `docs` | The guides and their pictures. |
| `viewer` | The 3D view. |
| `bom` | The parts list. |

## Change the design

1. Install [uv](https://docs.astral.sh/uv/). The first time, it fetches Python and the modelling library, [build123d](https://build123d.readthedocs.io/).
2. Change a number in `cad/params.py`.
3. Run `uv run cad/build.py`. It takes about 2 minutes.

The script first checks that nothing collides, that every part has a way in, and that every part prints without supports. If a check fails, it says why and writes nothing. If they pass, it writes new print files, pictures and the 3D view.

## Earlier work

The single-solenoid test rig and the first head designs are in the branch `archive/test-rig-and-early-heads`.

## License

MIT, see [LICENSE](LICENSE).
