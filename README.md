# church

Presentations for church lessons and talks. One folder per deck under `YYYY/`, authored in Slidev, Marp, or Quarto.

```sh
make install                                   # once: shared toolchain (needs Node >= 22.12, make, bash)
make new ENGINE=slidev NAME=2026-12-06-topic   # scaffold a deck (slidev | marp | quarto)
cd 2026/2026-12-06-topic
make serve                                     # live preview while authoring
make                                           # build dist/: pdf + pptx (html for Quarto)
```

`make help` lists everything, at the repo root and inside each deck. Quarto decks also need `make install-quarto`.
Agents: see [AGENTS.md](AGENTS.md).
