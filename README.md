# devops-school-iac

Material für den IaC-Teil der firmeninternen DevOps-Schulung: IaC-Konzepte am Beispiel von Terraform und AWS.

## Für Teilnehmer

Gearbeitet wird in `src/workdir`. Alles Weitere steht auf den Folien der Schulung.

## Repositories

| Repository | Sichtbarkeit | Inhalt |
|---|---|---|
| `devops-school-iac` (dieses) | öffentlich | Teilnehmermaterial: `src/workdir` (Startpunkt der Übungen) und `src/shared-resources-do-not-change` (gemeinsame Infrastruktur) |
| `devops-school-iac-trainer` | privat | Alles aus diesem Repo, dazu das Trainermaterial: `TRAINER.md`, Musterlösung (`src/solution`), Folien, Todo-Liste, `CLAUDE.md` |

Das Trainer-Repo baut auf der Historie dieses Repos auf. Für die Arbeit damit gelten diese Regeln:

1. **Änderungen fließen nur von hier ins Trainer-Repo, nie umgekehrt.** Teilnehmermaterial hier ändern und danach
   im Trainer-Repo `main` aus diesem Repo mergen. Trainermaterial nie in dieses Repo pushen.
2. **`main` muss immer im Ausgangszustand sein:** State-Key `participants/maxi.musterfrau/...` in `src/workdir`,
   keine Reste aus dem Live-Coding.
3. **Keine Zugangsdaten committen**, in keinem der beiden Repos: weder Access Keys noch Passwörter, weder in Code noch
   in Folien, Notizen oder Exporten. Auf den Folien stehen nur Platzhalter (`<User>`, `<Passwort>`, `<ACCESS_KEY_ID>`).
   Für die Schulung die echten Werte lokal eintragen, exportieren und die Änderung wieder verwerfen.
4. **Kein Terraform-State und keine generierten Dateien committen** (`participant-credentials.txt`, `*.tfstate`,
   `.terraform`, `node_modules`, Exporte unter `out/`). Die `.gitignore` deckt das ab, beim Mergen darauf achten,
   dass die Einträge erhalten bleiben.
5. **Keine echten Daten aus anderen Projekten** in Beispielen (Account-IDs, Ressourcennamen), sondern neutrale Werte
   wie `123456789012`.
