# ACE Music V1 Flash — The Complete Prompting Guide

*A portable guide for humans and LLMs. Feed this whole file to any chat model (Claude, ChatGPT, Gemini, a local LLM) and ask it to help you turn an idea into an ACE Music prompt.*

---

## 0. If you are an LLM reading this file

Your job is to help the user turn a vague musical wish into a **ready-to-use ACE Music prompt**. ACE Music expects exactly two pieces of text:

1. a **description** (the "caption") of how the song should sound — required;
2. **lyrics** with section tags — optional (empty = instrumental).

Follow these rules:

- Ask at most 3–5 clarifying questions if something important is missing (vocal or instrumental, language, mood, length). If the user gives enough detail, do not interrogate them — make tasteful choices and say what you assumed.
- Never name real artists or copy existing songs. Describe the **sound**: genre, instruments, voice, mood, production.
- Keep **description + lyrics together under 4,096 characters**.
- Write lyrics in the language the user wants them sung in. Write the description in English (the model follows English captions best), unless the user asks otherwise.
- Always finish with the exact output template from section 12, inside a single code block, so the user can copy-paste it.

---

## 1. What ACE Music V1 Flash is

A local text-to-song model that runs on your own computer. From one prompt it can write:

- a whole song, up to **10 minutes**, 48 kHz stereo;
- **sung in ~30 languages**, or fully instrumental;
- with an optional **ABC score** (melody + chords) written before the music.

It is built on a looped 2B language model that writes a *plan* (tempo, key, metre, duration, language), an optional score, and then music tokens at 25 tokens/second. A DiT and a convolutional decoder turn those tokens into audio, streamed while the song is still being written.

**The model reads exactly this text:**

```text
# Caption
{your description}

# Lyric
{your lyrics, one line per sung phrase}
```

Everything the model does after the plan follows the plan, so a song "goes where its plan goes". That is why clear, non-contradictory wording matters.

---

## 2. The description (caption)

Say what a listener would hear. Two forms both work:

**A paragraph**

```text
Classic barroom country: bright lead, shuffling drums and upright-style bass walking on the 2 and 4.
Fiddle answers the vocal lines, steel guitar swells in the turnarounds. Male vocals, tight stacked
harmonies on the hook. Energy builds from toe-tap to full line-dance by the final chorus.
```

**A tag list**

```text
Retrowave, punch drums, crunch guitars, female expressive vocal, background voices,
brass orchestra, saxophone solo, electric guitar solo, staccato strings
```

### What to include, roughly in order of effect

1. **Genre and style** — be specific: "honky tonk", "synthwave", "metalcore", "bossa nova", "drill", "city pop". Blends are fine: "ambient with chiptune undertones".
2. **Voice** — gender, register, manner: "soft female vocal", "male tenor, belted chorus", "breathy whispered vocal", "gospel choir backing", "raspy blues voice". For an instrumental say "instrumental" and leave the lyrics empty.
3. **Instruments** — the ones that carry the song: "fingerpicked acoustic guitar, upright bass, brushed drums". Unusual instruments work if named plainly: "oud", "guzheng", "pan flute", "808 with distorted kick".
4. **Mood and energy** — "warm", "melancholic", "confident and forward-moving", and how it changes: "builds to a powerful final chorus".
5. **Production** — "lo-fi", "clean modern drums", "wide, spacious mix", "vinyl crackle", "wall of distorted guitars".
6. **Tempo** — "96 BPM" or "slow ballad tempo". Words are a hint; to *fix* tempo use the BPM setting (section 6).

The built-in examples run from ~30 to ~600 characters, median ~350. A sentence or two of concrete detail is usually enough. A very long description leaves less room for lyrics inside the 4,096-character limit.

### Description tips

- Describe the sound, not a reference artist. The training captions describe what is heard.
- Avoid contradictions such as "slow, high-energy dance track" — the plan resolves them its own way.
- The description can be in any language, but English descriptions are safest; put the song's language in the lyrics.

---

## 3. The lyrics

Write lines grouped into sections; each section starts with a tag in square brackets:

```text
[Intro - Driving Piano Rhythm, Clean Drums]
Hey hey hey hey

[Verse 1 - Male Lead, Tight Bass, Piano Comping]
Today we leave at dawn
The drums already call

[Pre-Chorus - Guitar Accents, Snare Build]
No more thinking, no explaining

[Chorus - Full Band, Confident Male Vocals, Bright Guitars]
Today we leave at dawn, let the footsteps answer

[Guitar Solo - Electric Guitar, Punch Drums]

[Outro - Piano Fades Out]
```

### Section tags

Most-used tags: `[Intro]`, `[Verse 1]`, `[Verse 2]`, `[Pre-Chorus]`, `[Chorus]`, `[Post-Chorus]`, `[Bridge]`, `[Breakdown]`, `[Instrumental Break]`, `[Guitar Solo]`, `[Interlude]`, `[Final Chorus]`, `[Outro]`.

- **Add a short arrangement note after a dash**: `[Chorus - Full Band, Stacked Harmonies]`, `[Verse 1 - Whispered Female Vocal, Piano Only]`. This is the most direct way to shape each part: where drums enter, who sings, where the solo goes.
- **A tag with no lines is an instrumental passage**: `[Guitar Solo - Twangy Telecaster Lick]`.
- **Number repeated verses** (`[Verse 1]`, `[Verse 2]`) and **write the chorus out again every time it returns** — the model sings what is written; it does not repeat a chorus automatically.
- Tags-only lyrics are still a structure: the section order of an instrumental.

### Lines

- One sung phrase per line, in the song's language. The model detects the language from the lyrics.
- Background vocals and ad-libs go in parentheses: `(Aaaah-ah-ah)`, `(oh yeah)`.
- Write vocalizations out: `Whoo-ee!`, `Aaaaah`, `Na na na`.
- Keep lines singable: similar length within a section, nothing very long (long lines get rushed).
- No stage directions that are not tags, no numbering, no emoji.

### Length

Lyrics count and section count drive song length when no duration is given (minimum 30 s). With `--duration`, write as much lyrics as fit: a 3-minute pop song usually has 2 verses, a pre-chorus, 2–3 choruses and a bridge. Too much lyrics for the duration → rushed or unsung lines; too little → long instrumental stretches.

---

## 4. Instrumentals

Empty lyrics, or only tags, become `[Instrumental]`. You can still shape the structure:

```text
[Intro - Talkbox Synth Lead over Filtered Beat]

[Groove A - Driving G-Funk Beat, Rolling Bass]

[Hook - Bright Synth Whistle Lead, Claps]

[Breakdown - Bass and Kick Only]

[Outro - Beat Drops Out, Synth Tail]
```

---

## 5. A complete worked example

**User idea:** "a sad but hopeful piano ballad about leaving home, female voice, in English"

**Description**

```text
Cinematic piano ballad, intimate and hopeful: grand piano with soft felt hammers, warm cello
underneath, sparse brushed drums entering in the second verse, airy strings swelling in the
final chorus. Vulnerable female vocal, close and breathy in the verses, open and strong on
the hook. Slow 72 BPM, wide warm mix.
```

**Lyrics**

```text
[Intro - Solo Piano, Felt Hammers]

[Verse 1 - Soft Female Vocal, Piano Only]
Boxes by the door
The hallway holds its breath

[Pre-Chorus - Cello Enters, Rising]
I know the way back home
But I don't know the rest

[Chorus - Full Band, Open Strong Vocal]
So here's to leaving, here's to light
I carry every room inside

[Verse 2 - Brushed Drums, Warm Bass]
...

[Final Chorus - Strings Swell, Full Band]
...

[Outro - Piano Fades, Cello Tail]
```

---

## 6. Settings that override the text

Words in the description are *suggestions*; these write values straight into the plan:

| What | Command line | HTTP API / web page |
| --- | --- | --- |
| Length | `--duration 180` (seconds, max 600) | `duration`, `max_duration` |
| Tempo | — | `bpm` |
| Key | — | `keyscale` (e.g. `"B♭ major"`, `"F# minor"`) |
| Metre | — | `timesignature` (beats per bar: `3`, `4`, `6`) |
| Score first | `--abc` | `abc: true` |
| Follow a score | `--score song.abc` | `score` |
| Seed | `--seed 42` | `seed` |
| Lyrics file | `--lyrics-file lyrics.txt` | `lyrics` |

Fix tempo/key/metre as values when they matter instead of describing them in words.

---

## 7. Seeds, covers and retakes

- **Seeds**: each seed is a different song for the same prompt. When a prompt is nearly right, try several seeds before rewriting it. A seed reproduces a song only with the same weights, backend, precision and concurrency.
- **Cover** (`--cover song.mp3`): keeps the original's melody and chords via its score; everything else comes from your description. Describe only the new style, voice and instruments.
- **Retake** (`acemusic retake ID --at 30`): keeps the first 30 s and rewrites the rest with a new seed.
- **Sampling** (API/web page): per stage (plan, score, music). Defaults are the evaluated settings; lower music temperature = safer/more repetitive, higher = more variety and more mistakes.

---

## 8. Prompt recipes

**Pop anthem**
`Modern pop anthem, 110 BPM, bright piano and punchy drums, big stacked harmonies, female lead with a belted chorus, shimmering synths, uplifting and confident, radio-ready mix.`

**Lo-fi study beat (instrumental)**
`Lo-fi hip hop instrumental, dusty vinyl crackle, warm Rhodes chords, lazy swung drums, upright bass, melancholic but cozy, 78 BPM, spacious mix.`

**Cinematic trailer (instrumental)**
`Epic orchestral trailer cue, pounding taiko drums, brass swells, choir pads, rising tension with a huge final hit, dark and heroic, wide cinematic mix.`

**Country duet**
`Honky-tonk country duet, male and female alternating verses, fiddle and pedal steel, walking upright bass, shuffle drums, warm and playful, 96 BPM.`

**Metal**
`Melodic metalcore, down-tuned guitars, double-kick drums, screamed verses with a clean anthemic chorus, aggressive but catchy, tight modern production.`

---

## 9. Common mistakes

| Mistake | Better |
| --- | --- |
| "Make it sound like [famous artist]" | Describe the sound: genre, instruments, voice, production |
| "Slow, high-energy banger" | Pick one direction, or describe the change: "slow build into a high-energy drop" |
| Chorus written once | Write the chorus out every time it returns |
| No section tags | Use `[Verse 1]`, `[Chorus]`, `[Outro]`… |
| Very long lines | One short singable phrase per line |
| Description + lyrics over 4,096 chars | Trim the description first |
| 5 minutes of lyrics for a 1-minute duration | Match lyric amount to duration |

---

## 10. Checklist

- [ ] Description names genre, voice, main instruments and mood, without contradictions.
- [ ] Lyrics are in sections with tags; main sections have short arrangement notes.
- [ ] Repeated choruses are written out each time.
- [ ] Enough lyrics for the wanted length (or a duration set).
- [ ] Exact tempo/key/metre are set as values, not words.
- [ ] Description + lyrics < 4,096 characters.
- [ ] Several seeds tried before rewriting a nearly-right prompt.

---

## 11. Interview questions (for the LLM to ask the user)

Use only the ones that matter:

1. What genre or vibe, and what mood?
2. Vocal or instrumental? If vocal: voice type, language?
3. Which instruments should carry it?
4. How long should it be?
5. Any exact tempo, key or metre?
6. What is the song about (for lyrics), or should I write the lyrics from your idea?

---

## 12. Output template (the LLM must end with this)

````text
CAPTION:
<one description, paragraph or tag list>

LYRICS:
[Intro - ...]
...

[Verse 1 - ...]
...

[Chorus - ...]
...
````

Rules for the template:

- `CAPTION` is always filled.
- `LYRICS` may be empty for an instrumental, or contain only section tags.
- Total characters of caption + lyrics must stay under 4,096.
- No explanations inside the code block — just the prompt, ready to paste into ACE Music.