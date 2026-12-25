# GameSci-Lite Homebrew Tap

Official Homebrew Tap for **GameSci-Lite** Rust CLI tools (signed & Apple Notarized macOS Apple Silicon + Linux x86_64 binaries).

```bash
brew tap gamesci-lite/tap
```

## Available Formulae

| Formula | Suite | Description |
| --- | --- | --- |
| `titan-chrome-pilot` | [Pilot](https://pilot.gamesci-lite.com) | Pure-Rust MCP bridge & Native Messaging host for Chrome |
| `mj-atlas` *(alias: `mj_atlas`)* | [R_LIT](https://rlit.gamesci-lite.com) | Game sprite & texture atlas packer with polygon meshes & Godot SDK |
| `ui-trim` | [R_LIT](https://rlit.gamesci-lite.com) | Strip AI checkerboards & red crop lines from game UI PNGs |
| `textexture` | [R_LIT](https://rlit.gamesci-lite.com) | Stylized game art-text PNG & BMFont atlas generator |
| `img-resize` *(alias: `img_resize`)* | [R_LIT](https://rlit.gamesci-lite.com) | Batch game texture resizer & channel budget optimizer |
| `looplog` | [R_LIT](https://rlit.gamesci-lite.com) | Local 24h SQLite debug log ingest & split-pane viewer for AI loops |
| `audiogen` | [R_LIT](https://rlit.gamesci-lite.com) | Procedural game SFX synthesizer & MP3/WAV/FLAC audio pipeline |
| `maquette` | [R_LIT](https://rlit.gamesci-lite.com) | Kit-style low-poly 3D modeling GUI & headless CLI |
| `deskpet` | [R_LIT](https://rlit.gamesci-lite.com) | Borderless transparent 3D/Spine desktop mascot powered by Bevy |

### Example
```bash
brew install gamesci-lite/tap/ui-trim
brew install gamesci-lite/tap/mj-atlas
```
