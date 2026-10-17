# The music

The cartridge's **18 tunes**, taken **by running its own sound engine** outside the emulator (`tools/musica.py`), to MP3. Each one has been checked against what the cartridge really writes to the PSG and the SCC in openMSX: **the same frame by frame**, all 18. Only the tunes; not the sound effects.

The engine (bank 4) drives eight channels: three on the PSG and five on the SCC. Each sound has a header with its channels (`p04:6268`): sound effects use two and tunes six, seven or eight. Seven tunes keep their scores in bank 10 (`p04:604E`).

### 0x31 The intro

*Requested by `p07:602A`.*

<audio controls preload="none" src="audio/musica_31.mp3?v=3e68efab"></audio>

### 0x30 Character chosen

*Requested by `p00:4BEF` and `p00:4C3D`.*

<audio controls preload="none" src="audio/musica_30.mp3?v=f1640484"></audio>

### 0x34 A stage begins

*Requested by `p00:4185`, at the start of each list.*

<audio controls preload="none" src="audio/musica_34.mp3?v=d3dd034f"></audio>

### 0x38 Stage 1

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_38.mp3?v=eaa95740"></audio>

### 0x39 Stage 2

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_39.mp3?v=763a25b5"></audio>

### 0x3A Stage 3

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_3A.mp3?v=0f3a0342"></audio>

### 0x3B Stage 4

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_3B.mp3?v=950c9538"></audio>

### 0x3C Stage 5

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_3C.mp3?v=938b993f"></audio>

### 0x3D Stage 6

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_3D.mp3?v=3a962a8e"></audio>

### 0x37 The secret stages

*Requested by `p00:4185`, fases 7, 8 and 9.*

<audio controls preload="none" src="audio/musica_37.mp3?v=cb2162ad"></audio>

### 0x35 The boss is coming

*Requested by `p00:4185`.*

<audio controls preload="none" src="audio/musica_35.mp3?v=90b2b549"></audio>

### 0x36 The boss

*Requested by `p00:4185`, at the end of each list.*

<audio controls preload="none" src="audio/musica_36.mp3?v=ae14b8c8"></audio>

### 0x2D The stage 3 boss

*Requested by `p03:B7B8`.*

<audio controls preload="none" src="audio/musica_2D.mp3?v=20cd156b"></audio>

### 0x51 The trip to the secret place

*Requested by `p08:9D39`.*

<audio controls preload="none" src="audio/musica_51.mp3?v=7a1210ea"></audio>

### 0x0A The player is hit

*Requested by `p02:8765`.*

<audio controls preload="none" src="audio/musica_0A.mp3?v=8b5a3628"></audio>

### 0x0C The tune at `p03:A768`

*Requested by `p03:A768` and `p03:AF7A`.*

<audio controls preload="none" src="audio/musica_0C.mp3?v=23240df6"></audio>

### 0x33 Game over

*Requested by `p00:4D19`.*

<audio controls preload="none" src="audio/musica_33.mp3?v=88d3c5eb"></audio>

### 0x32 The ending

*Requested by `p07:7C3A`.*

<audio controls preload="none" src="audio/musica_32.mp3?v=bbad703c"></audio>

Tune 0x2F, requested at character select (`p00:4B9D`), makes no sound: it is silent in openMSX too.
