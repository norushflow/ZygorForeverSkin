# ZygorForeverSkin

Übergeordnet im lokalen Gesamtprojekt: `../../../CLAUDE.md`. Den jeweiligen Ablauf nur bei Bedarf laden.

Ein Skin für den Zygor-Guideviewer in Retail und Forever (`ZygorGuidesViewer`, `ZygorGuidesViewerForever`; nur lesen). Zygor-Bedienlogik und Optionen erhalten, geschützte und verbotene Frames auslassen. Ordner- und Addonname bleiben.

- Prüfen: `./tools/check-local.sh` testet gegen beide installierten Zygor-Versionen. `--static` lässt diese Tests weg (so läuft es auf GitHub). ZIP: `./tools/build.sh`.
- `.pkgmeta` muss zur ZIP-Dateiliste passen. Keine Zygor-Dateien oder lokalen Schriften ins Repo oder ZIP.
- Release (nur nach Freigabe), CurseForge 1804033, Wago j6jAexNR: vorher den vollen lokalen Check und bei Änderungen den Spieltest. TOC-Version und `RELEASE_NOTES.md` (Englisch, erster Abschnitt `## vVERSION`) auf `main`; Veröffentlichung nach dem gemeinsamen Release-Ablauf.
