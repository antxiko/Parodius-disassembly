# Curiosities

## The pause words

While paused (F1) a word can be typed, followed by RETURN (`p08:9BE8`, table `p08:9C64`). Only one counts per game (`0xE26D`):

- KONAMI, BUTAKO, TAKO18TH and PARO: the bell (the object that changes when shot, `0xE9E0`) always comes out with value 8, 7, 6 or 2;
- ZENBU (“everything”): barrier, speed, missile, laser and option at once (`p00:544F`);
- KATAI (“hard”): a barrier that takes 20 hits (`0xE26F`).

## Three secret stages

Stages 1, 4 and 5 each have a spot (table `p08:9DEB`: a scroll and a height) which, if the character goes through it, takes the game to stage 7, 8 or 9 (`p08:9D77`), with its own tune. Each one, once per game (`0xE270`). The game then goes on in stage 2, 5 or 6.

## “This year too, count on Konami”

Stage 8 spells 今年もコナミをよろしく with the red balls of its map ([The stages](THE-STAGES.html)).

## The explosions shout

Each stage has its own kana shout for exploding enemies: ほんげー, どしぇー, やめてー or ひでぶ! ([The enemies](THE-ENEMIES.html)).

## Saving the game on the Game Master 2

At start-up, Parodius looks in all four slots for a cartridge with “YZ” at 0x4010 (`p00:5620`): the *Game Master 2*. If it is there, while paused the S key saves the game to its SRAM (`p00:5532`) and L loads it and redraws the stage (`p00:555E`), in a file called PARO (`p00:560F`; orders 0x0A and 0x0B of its `p04:8000`).

Measured in openMSX with the SRAM unformatted: it says SAVE COMPLETED although nothing was saved (Parodius only checks the carry flag, and the *Game Master 2* reports the error in A, `p04:8077`), and then LOAD FAILED.

## The scenery flickers

In stage 4, between scrolls 0x130 and 0x16F, one frame in 32 is sent without characters 0x53-0x95 (`p01:664A`).

## The dreams Tako leaves alone

The ending is not a victory: Tako sees that the dreams of the people of Earth are power and money, thinks of reprogramming them and in the end leaves them be ([The sequences](THE-SEQUENCES.html)).

## What is still open

- What “boss 2” of stage 1 is: a 600-frame wait with no graphics before the penguin (`p02:8793`).
- The event stage 4 waits for before the cooks (`0xE3E8`, `p01:70D8`): in the recorded games it did not end by itself.
- Saving on the *Game Master 2* with a formatted SRAM: not tested.
- What each bell value changes, and whether each is one of the eight timed effects.
- Whether the title options change the difficulty.
