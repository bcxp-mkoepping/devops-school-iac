# devops-school-iac

Material für den IaC-Teil der firmeninternen DevOps-Schulung: IaC-Konzepte am Beispiel von Terraform und AWS.

## Für Teilnehmer

Gearbeitet wird in `src/workdir`. Alles Weitere steht auf den Folien der Schulung.

## Für Trainer

Dieses Repo enthält nur das Teilnehmermaterial (`src/workdir`, Startpunkt der Übungen).
Folien, Musterlösung, gemeinsame Infrastruktur und Trainer-Anleitung liegen im privaten Repo
`devops-school-iac-trainer`. Beide Repos werden nebeneinander geklont und unabhängig gepflegt, nicht gemergt.

1. **`main` muss immer im Ausgangszustand sein:** State-Key `participants/maxi.musterfrau/...` in `src/workdir`,
   keine Reste aus dem Live-Coding.
2. **Kein Trainermaterial hierher**, auch nicht vorübergehend.
3. **Keine Zugangsdaten committen**: weder Access Keys noch Passwörter.
4. **Kein Terraform-State committen** (`*.tfstate`, `.terraform`). Die `.gitignore` deckt das ab.
5. **Keine echten Daten aus anderen Projekten** in Beispielen (Account-IDs, Ressourcennamen), sondern neutrale Werte
   wie `123456789012`.
