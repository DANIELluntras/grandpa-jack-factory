# Verificare mediu cloud – 2026-12-20

Scop: validarea productiei video automate in cloud, fara calculatorul Windows.
Nu s-a randat nimic din proiect. Se poate re-verifica oricand cu `bash scripts/check_env.sh`.

| # | Verificare | Rezultat | Detalii |
|---|---|---|---|
| 1 | GitHub conectat, repository identificat | PASS | `DANIELluntras/grandpa-jack-factory`, branch `main`, push permis |
| 2 | `Jack-Factory-Test01.zip` sau fisierele extrase | FAIL | Nu exista in repo si nici in container |
| 3a | Python | PASS | 3.13, cu Pillow si NumPy |
| 3b | Node.js / npm | PASS | 22.23 / 10.9 |
| 3c | FFmpeg | PASS | 6.1.1: H.264, H.265, VP9, AAC, MP3; drawtext, subtitles, zoompan |
| 3d | Randare HTML (Chromium + Playwright) | PASS | Functioneaza |
| 4 | Executie cod + generare MP4 | PASS | MP4 de test 1280x720, H.264 + AAC; si pipeline Python → FFmpeg |
| 5a | moviepy, OpenCV, pydub | FAIL | Lipsesc; se instaleaza din PyPI (accesibil) |
| 5b | Voce (text-to-speech) | FAIL | Nicio unealta instalata; Microsoft Edge TTS e blocat de reteaua mediului |
| 5c | GPU | FAIL | Nu exista; randarea merge doar pe CPU (4 nuclee, 15 GB RAM) |
| 5d | Blender (3D) | FAIL | Nu e instalat |

## Limitari
- Containerul e temporar: tot ce trebuie pastrat se salveaza in acest repository.
- Fisierele mari (video final, asset-uri grele) ar trebui puse cu Git LFS sau ca Release, nu direct in git.

## Pasul urmator
Adauga `Jack-Factory-Test01.zip` in radacina repository-ului (sau extrage-l in `assets/`), impreuna cu `CLAUDE.md`.
