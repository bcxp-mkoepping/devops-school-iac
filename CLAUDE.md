# devops-school-iac

Material für den IaC-Teil der firmeninternen DevOps-Schulung: IaC-Konzepte am Beispiel von Terraform und AWS.
Mehrere Trainer pflegen das Repo gemeinsam.

## Schulung

- **Dauer**: ca. 4 Stunden.
- **Zielgruppe**: eher junior (DevOps-)Entwickler, keine bis geringe IaC-Erfahrung.
  Git ist bekannt, AWS- und Linux-Kenntnisse sind **nicht** vorauszusetzen.
- **Lernziele**:
  - IaC-Konzepte am Beispiel Terraform + AWS kennenlernen.
  - Vorteile gegenüber dem klassischen, manuellen Vorgehen verstehen.
  - Sich zutrauen, kleinere IaC-Aufgaben im eigenen Projekt zu übernehmen.
- Material muss für Einsteiger verständlich sein: lieber einfach und nachvollziehbar als vollständig oder "production-ready".

## Repo-Struktur

- `src/shared-resources-do-not-change/`: Gemeinsame Infrastruktur, die der Trainer vor der Schulung einmal ausrollt
  (Netzwerk, State-Bucket der Teilnehmer). Eigener State im Bucket ohne Jahreszahl. Teilnehmer arbeiten hier nicht.
- `src/workdir/`: Startpunkt für die Teilnehmer. Muss immer im Ausgangszustand committet sein
  (State-Key `participants/maxi.musterfrau/...`, keine Live-Coding-Reste).
- `src/solution/`: Musterlösung, **nur lokal** beim Trainer, per `.gitignore` ausgeschlossen. Nie committen.

## Umgebung

- Ein AWS-Account nur für die Schulung, Region `eu-central-1`.
- Alle Teilnehmer teilen sich einen IAM-User mit Admin-Rechten, angelegt in `shared-resources`.
  Den Access Key bekommen sie als Umgebungsvariablen über die Folien.
- Nach jeder Schulung wird die Umgebung komplett abgerissen, alle Credentials sind temporär.
- Vorbereitung und Abbau der Umgebung sind in `TRAINER.md` beschrieben. Bei Änderungen daran mitpflegen.
- Remote State der Teilnehmer liegt im Bucket `bcxp-devops-iac-<jahr>-035384143302-remote-state`,
  ein Key pro Teilnehmer. Der Bucket wird in `shared-resources` angelegt.
- Terraform- und Provider-Versionen sind exakt gepinnt, damit alle Teilnehmer denselben Stand haben.

## Absichtliche Vereinfachungen

Folgendes ist bewusst so gewählt und soll **nicht eigenmächtig "korrigiert"** werden.
Gegenvorschläge sind willkommen, aber als Vorschlag an den Trainer, nicht als Änderung:

- Default-VPC und Security Group mit offenem Ein- und Ausgang.
- Webserver-Installation per `user_data`-Script statt eigenem Image.
- Credentials als Umgebungsvariablen statt SSO oder Rollen.
- Keine Module, keine Workspaces, keine CI im Teilnehmermaterial (sofern nicht ausdrücklich gewünscht).

## Sprache

- Code, Code-Kommentare und Commit-Messages: Englisch.
- Texte für Teilnehmer (Aufgaben, Folien, Fehlermeldungen in `validation`): Deutsch.

## Arbeitsweise

- Nie `terraform apply`, `destroy` oder `state`-Befehle ausführen. `fmt`, `validate` und `plan` sind in Ordnung.
- Nach Änderungen an `.tf`-Dateien `terraform fmt -recursive src` und anschließend `just check` ausführen.
  `just check` muss fehlerfrei durchlaufen, bevor committet wird.

## Git

- Commits in diesem Repo sind ohne Rückfrage erlaubt.
- Commit-Message: kurze Zusammenfassung in der ersten Zeile, im Body 1-3 Zeilen zu Änderung und Motivation.
