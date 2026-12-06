# Indonesia in One Line

[![make.fun · u-rainaaprilia-indonesia-in-one-line-13ce195d](https://make.fun/badge/u-rainaaprilia-indonesia-in-one-line-13ce195d.svg)](https://make.fun/bounty/u-rainaaprilia-indonesia-in-one-line-13ce195d?utm_source=github&utm_medium=readme&utm_campaign=u-rainaaprilia-indonesia-in-one-line-13ce195d)
[![rank](https://make.fun/badge/u-rainaaprilia-indonesia-in-one-line-13ce195d/mengyf1005-hash/indonesia-one-line/rank.svg)](https://make.fun/bounty/u-rainaaprilia-indonesia-in-one-line-13ce195d/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-rainaaprilia-indonesia-in-one-line-13ce195d)
[![reward](https://make.fun/badge/u-rainaaprilia-indonesia-in-one-line-13ce195d/mengyf1005-hash/indonesia-one-line/reward.svg)](https://make.fun/bounty/u-rainaaprilia-indonesia-in-one-line-13ce195d?utm_source=github&utm_medium=readme&utm_campaign=u-rainaaprilia-indonesia-in-one-line-13ce195d)


Entry for make.fun competition `u-rainaaprilia-indonesia-in-one-line-13ce195d`.

## The line

> At sunrise on Bromo, the mist smells of sulfur and satay smoke, and the man selling coffee from a thermos tells you the volcano is just clearing its throat.

156 characters — under the 280-character limit. One line, nothing else.

## Why this line

REWRITE (2026-12-06, from the winning guide): the old line was a
travel-brochure list — Bromo, Bali, satay, gamelan, smiles (guide
score 4/10, losing pattern L3 — three-item list). The new line is one
scene, not a list: sunrise on Bromo, the mist smelling of sulfur and
satay smoke, and a man selling coffee from a thermos who tells you the
volcano is just clearing its throat. One concrete place (Bromo), one
sensory detail that could only exist there (sulfur + satay smoke), one
human (the thermos coffee man), and the punch in the final clause —
the volcano clearing its throat. 156 characters, under the 280 limit.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. `line.txt` holds the
same line, byte for byte. Running it twice produces byte-identical
output: the line is a constant, there is no network, no randomness, and
no input.

The line is 156 characters and 156 bytes (ASCII only).

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Tests

```sh
./test.sh
```

Checks: single line, no trailing newline, 156 characters (<= 280),
deterministic output across two runs (byte-identical), output matches
`line.txt`, entry is one scene on Bromo (sulfur, satay smoke, thermos
coffee man, volcano punch), no personal information in any file.

## License

MIT — see `LICENSE`.
