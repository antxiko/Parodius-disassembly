# The texts

All the texts are in Japanese, with 8 x 8 kana and kanji. Each screen loads its own letters, so they have been read **by their shape** (`tools/textos.py`, with the table in `tools/fuente_textos.py`), on the VRAM rebuilt from the ROM. Three very small kanji were read from context (魔, 事 and 返). The characters speak Kansai dialect, except Goemon (Edo speech) and Popolon.

## The title

| Japanese | Translation |
|---|---|
| 〜 タコは地球を救う 〜 | Tako saves the Earth |
| どれで あそびまっか? | What shall we play? |
| 1人で らくしょうパターン! | One player: a piece of cake! |
| 1人で じごくを見る! | One player: go and see hell! |
| 2人で らくしょうパターン! | Two players: a piece of cake! |
| 2人で 思わず しんけんになる! | Two players: you'll end up playing for real! |

## Character select

だれを えらびますか? 1人め — Who do you choose? Player 1.

## The intro

### Screen 1

    わては、バグだけは のこしたらあかんのや。
    時としてバグは、どないなもんよりも
    つろう、悲しい。
    せやかて、バグこそが
    あたらしい プログラムを
    食いつぶしてしまいよんねんから。
    タコの日記より

Bugs must never be left in. Sometimes nothing is harder or sadder than a bug, because bugs end up eating new programs. — From Tako's diary.

### Screen 2

    わては タコだす。
    わてのしごとは 『夢と希望プログラマー』 だす。
    宇宙を旅しながら いろんな星の人に
    『夢』 ちゅーもんを あたえとりまんのだす。

I'm Tako. My job is “programmer of dreams and hope”. I travel through space giving people on many planets those things called “dreams”.

### Screen 3

    わての宿敵は 『バグ』 いうねん。
    一生けんめいプログラミングしてこさえた
    わての夢を 平気で食いつぶしよる。
    ほんま 許されへんやっちゃ!

My sworn enemy is called “Bug”. It calmly eats the dreams I program with all my heart. Unforgivable!

### Screen 4

    そのバグが どうやら小惑星帯に本拠地を
    かまえ、地球人の夢をうばっとるらしい。
    そういうたら最近の地球人のプッツン!
    あれはどない考えてもバグの仕業やで。

It seems that Bug has set up its base in the asteroid belt and is stealing the dreams of the people of Earth. Come to think of it, the way people on Earth keep snapping lately… that has to be the Bug's doing.

### Screen 5

    そないなわけで、わてをふくめた
    5人のスペースファイターが
    地球人の夢をとりもどすため
    小惑星帯に向けて、飛び立ったんや。

So five space fighters, me included, took off for the asteroid belt to bring back the dreams of the people of Earth.

### Screen 6

    わては ペンギンいうねん。
    南極やら 夢大陸やら旅して
    ひといきついた思たら つぎは宇宙やて。
    ペン子ちゃんとのデート どないしょ!

I'm the penguin. I've travelled the South Pole and the land of dreams, and just as I was catching my breath, now it's space. What about my date with Penko?

### Screen 7

    てやんでえ!べらんめえ!あったぼ〜よ!
    バグだか バカだか知らね〜が
    おれの手にかかっちゃあ おしめえよ!
    おれは ゴエモンだぜっ!

What the heck! Blimey! You bet! Bug or bozo, I don't know what it is, but once it's in my hands, it's done for! I'm Goemon!

### Screen 8

    わたしが ポポロンです。
    魔物たいじときいては
    じっとしていられません。
    かならず バグをたおして見せましょう!

I am Popolon. When there are monsters to slay, I cannot sit still. I will defeat the Bug, without fail!

### Screen 9

    ビッグバイパーだす。 わても すっかり
    オンボロだすが 足手まといにならんよう
    小さな事からコツコツとがんばりますさかい、
    よろしゅうに たのみます。

I'm Vic Viper (ビッグバイパー). I'm a real old wreck by now, but so as not to be a drag I'll do my best, bit by bit, starting with the small things. I'm counting on you.

## The ending

    ああ しんどかった。
    ほな、地球人の夢 見てみよ。

Phew, that was tough. Well then, let's look at the dreams of the people of Earth.

    有名大学 · 地位! · 名誉! · 権力! · 女! · 金!

A famous university · status! · honour! · power! · women! · money! (these six are drawings, not letters)

    これが地球人の夢かいな。
    何や、しょうもないもんばっかしやなあ。
    えらい目におうて とり返したいうのに
    アホらしゅうなってきたわ。

So these are the dreams of the people of Earth? Well, nothing but rubbish. After all I went through to win them back, it all feels silly now.

    わては もっと…何というか。 人々が
    忘れかけとる あたたかいもんや思とったのに。
    しゃあない、わての考えとる夢を
    プログラミングしたろ!

I thought they'd be something more… how to put it, something warm that people are forgetting. No choice then: I'll program the dreams I have in mind!

    うんにゃ、やめとこ。地球人かて
    アホやないんやさかい、自分にとって
    もっと大切なもんは何か
    おいおい わかってくるやろ。

No, better not. The people of Earth aren't fools either: little by little they'll work out what matters most to them.

    それを信じて 他の星まわってこよ。
    また何年かすぎて来てみたら
    ちっとは ましになっとるやろ。
    ほな、そん時まで あんじょうがんばりや!

Trusting in that, I'll go round the other planets. If I come back in a few years, maybe they'll be a bit better. Until then, keep it up!

    あんさんの夢は 何だすか?
    THE END

And what is your dream? — THE END

## In English, in the ROM

1P, HI, SAVE COMPLETED / FAILED and LOAD COMPLETED / FAILED (the letters at `p09:A068`), THE END and the six pause words (`p08:9C64`).

The labels of the power-up bar are in [The characters](THE-CHARACTERS.html); the explosion shouts, in [The enemies](THE-ENEMIES.html); and the stage 8 message, in [The stages](THE-STAGES.html).
