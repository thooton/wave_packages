# Mockups

Open the HTML in a desktop browser or render each 240×320 state to a PNG:
`python3 shoot.py feed.html out/` (Playwright and Chrome). Example video
pictures come from Dreaming's public image host; no copies are kept here.

- `feed.html`: the current fixed-card vertical feed, rendered before the
  app was changed. Includes the initial viewport, keypad scroll, Menu,
  numeric difficulty jump, and the feed with images pending after a jump.
  Uses normal sans-serif typography, plain difficulty labels and the same
  thumbnail slot for every video.

## Historical mockups (1.0.6)

- `explore.html`: six directions. **Luna** (the moon waxes with the
  difficulty), **Función** (a tiny cinema: the selected video opens to its
  picture), **Lotería** (each video a lotería card), **Azulejo** (house-number
  tiles), **Dial** (a radio dial tuned to a difficulty), **Crepúsculo** (the
  colour of the sky is the difficulty).
- `crepusculo.html`: the one 1.0.6 was built from: Crepúsculo's sky with
  Función's picture, in every state. `crepusculo.js` holds the colours and
  sizes the app uses.

Why this one: the number and its colour say the level before anything is
read, the picture says what the video is about, and the two rows after it
say what is next. Luna's discs were charming but small, and said little
between 30 and 60, where most videos are. Lotería showed one video at a
time. Azulejo and Dial read well but gave the picture no room.
