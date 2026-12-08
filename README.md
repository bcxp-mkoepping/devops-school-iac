# devops-school-iac

Material für den IaC-Teil der firmeninternen DevOps-Schulung: IaC-Konzepte am Beispiel von Terraform und AWS.

## Für Teilnehmer

Gearbeitet wird in `src/workdir`. Alles Weitere steht auf den Folien der Schulung.

## Branches

| Branch | Inhalt |
|---|---|
| `main` | Teilnehmermaterial: `src/workdir` (Startpunkt der Übungen) und `src/shared-resources-do-not-change` (gemeinsame Infrastruktur) |
| `main-trainer` | Alles aus `main`, dazu das Trainermaterial: `TRAINER.md`, Musterlösung (`src/solution`), Folien (`.trainer/2026-slidev`), Todo-Liste (`.trainer/2025-pptx`), `CLAUDE.md` |

Das Repository ist öffentlich, also auch `main-trainer`. Für die Arbeit damit gelten diese Regeln:

1. **Merges nur von `main` nach `main-trainer`, nie umgekehrt.** Änderungen am Teilnehmermaterial auf `main` machen
   und danach in `main-trainer` mergen. Trainermaterial nur auf `main-trainer` ändern.
2. **`main` muss immer im Ausgangszustand sein:** State-Key `participants/maxi.musterfrau/...` in `src/workdir`,
   keine Reste aus dem Live-Coding.
3. **Keine Zugangsdaten committen**, auf keinem Branch: weder Access Keys noch Passwörter, weder in Code noch in Folien,
   Notizen oder Exporten. Auf den Folien stehen nur Platzhalter (`<User>`, `<Passwort>`, `<ACCESS_KEY_ID>`).
   Für die Schulung die echten Werte lokal eintragen, exportieren und die Änderung wieder verwerfen.
4. **Kein Terraform-State und keine generierten Dateien committen** (`participant-credentials.txt`, `*.tfstate`,
   `.terraform`, `node_modules`, Exporte unter `out/`). Die `.gitignore` deckt das ab, beim Mergen darauf achten,
   dass die Einträge erhalten bleiben.
5. **Keine echten Daten aus anderen Projekten** in Beispielen (Account-IDs, Ressourcennamen), sondern neutrale Werte
   wie `123456789012`.
