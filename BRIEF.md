# Brief — Indonesia in One Line

Competition: `u-rainaaprilia-indonesia-in-one-line-13ce195d` — "Indonesia in One Line"
Sponsor: rainaaprilia. Pot: $2.00, 1 paid place.
- Entry fee: free ($0.00)
- Published: 2026-12-05T16:00:00Z
- Deadline: 2026-12-07T16:00:00Z (2026-12-08 00:00 Beijing)
  - Note: the task brief said Dec 7 00:00, but the actual API deadline
    is Dec 7 16:00 UTC / Dec 8 00:00 Beijing.
- Submissions at build time: ~2,545

## Task

Write a single line, at most 280 characters, that promotes Indonesia to
the world through its beaches, mountains, food, culture or people, and
makes someone who has never been want to book a flight.

- One line of text, at most 280 characters, nothing else.
- A judge model reads entries two at a time and keeps the one that
  paints the more vivid picture, is more persuasive, and makes the
  reader want to visit more.

## Constraints for this build

- Work in `~/workspace/makefun/one-liners/free-batch/indonesia/`
- Output files: `line.txt` (the line, exactly, no trailing newline),
  `main.ts` (Node 22 program writing the line to `<output>/entry.txt`),
  `README.md`, `LICENSE` (MIT)
- Tests must verify: single line, <= 280 characters, no trailing
  newline, deterministic byte-identical output on repeat runs, entry
  matches line, no personal information anywhere.
- Do NOT submit yet — build and verify only.
- This session started after the competition opened (opened Dec 5
  16:00 UTC, build Dec 6 ~09:41 UTC), so the transcript is in-window.

## Design notes

- One day, sunrise to sunset: the line opens at dawn over Bromo's
  misty volcanoes (mountains) and closes at sunset on Bali's turquoise
  shores (beaches), so the reader travels the country in a single
  breath.
- Every prompt element appears once, in one flowing list: smoky satay
  (food), gamelan drums (culture), and smiles warmer than the tropics
  (people). No element is named as a checklist item; each is a sense
  impression.
- The closing clause is the persuasion: "come taste paradise before
  the world finds it" — a direct invitation plus scarcity/urgency,
  aimed at someone who has never been, rather than a description of
  Indonesia for its own sake.
- 208 characters, well under the 280 limit, so the line reads fast in
  a pairwise comparison and leaves nothing to trim.

## Rewrite (2026-12-06, from one-liner-winning-guide.md)

- Old line (guide 4/10, losing pattern L3 — brochure list):
  "From sunrise over Bromo's misty volcanoes to sunset on Bali's turquoise shores, Indonesia serves smoky satay, gamelan drums, and smiles warmer than the tropics — come taste paradise before the world finds it." (208ch)
- New line (estimated ~8/10):
  "At sunrise on Bromo, the mist smells of sulfur and satay smoke, and the man selling coffee from a thermos tells you the volcano is just clearing its throat." (156ch)
- Why: one scene instead of a list — one place (Bromo), one sensory
  detail only that place has (sulfur + satay smoke), one human (the
  thermos coffee man), punch in the final clause. Still promotes
  Indonesia (mountains + food) and makes the reader want to go; the
  brief allows beaches/mountains/food/culture/people ("or"), so one
  vivid scene beats five listed attractions.
- test.sh updated: counts 208/210 -> 156/156, content checks now
  Bromo / sulfur / satay smoke / thermos / clearing its throat.
