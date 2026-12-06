// Indonesia in One Line — u-rainaaprilia-indonesia-in-one-line-13ce195d
//
// One line, 280 characters or fewer: promote Indonesia to the world
// through its beaches, mountains, food, culture or people, and make
// someone who has never been want to book a flight.
// This program writes that line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (156 characters,
// 156 bytes in UTF-8 — no non-ASCII characters).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "At sunrise on Bromo, the mist smells of sulfur and satay smoke, and the man selling coffee from a thermos tells you the volcano is just clearing its throat.";

const MAX_CHARS = 280;
if (LINE.length === 0) throw new Error("entry line must not be empty");
if (LINE.includes("\n") || LINE.includes("\r")) {
  throw new Error("entry line must be a single line");
}
if (LINE.length > MAX_CHARS) {
  throw new Error(`entry line is ${LINE.length} chars, over the ${MAX_CHARS}-char limit`);
}
if (!LINE.endsWith(".")) throw new Error("entry line must end with a period");

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
