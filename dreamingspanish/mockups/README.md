# Mockups

Drawn before the app was changed, at the phone's own 240x320. Open the HTML
in a browser (video pictures load from Dreaming's public image host; no
copies are kept here), or render every phone to a PNG with
`python3 shoot.py crepusculo.html out/` (needs Playwright and Chrome).

- `explore.html`: six directions. **Luna** (the moon waxes with the
  difficulty), **Función** (a tiny cinema: the selected video opens to its
  picture), **Lotería** (each video a lotería card), **Azulejo** (house-number
  tiles), **Dial** (a radio dial tuned to a difficulty), **Crepúsculo** (the
  colour of the sky is the difficulty).
- `crepusculo.html`: the one the app is built from: Crepúsculo's sky with
  Función's picture, in every state. `crepusculo.js` holds the colours and
  sizes the app uses.

Why this one: the number and its colour say the level before anything is
read, the picture says what the video is about, and the two rows after it
say what is next. Luna's discs were charming but small, and said little
between 30 and 60, where most videos are. Lotería showed one video at a
time. Azulejo and Dial read well but gave the picture no room.
