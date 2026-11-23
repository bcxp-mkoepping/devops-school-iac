# Trainer-Anleitung

Vorbereitung, Durchführung und Abbau der Schulungsumgebung für den IaC-Teil.

## Voraussetzungen

- Admin-Zugang zum Schulungs-Account `035384143302` über SSO (eigene Credentials, nicht der Teilnehmer-Key):
  1. Im Portal https://bettercallpaul.awsapps.com/start/#/ anmelden, beim Account auf "Access keys" klicken.
  2. Entweder die Umgebungsvariablen in das Terminal kopieren, oder den Block für `~/.aws/credentials` dort einfügen.
     Beim Credentials-Block ist der Profilname der Text in eckigen Klammern (z. B. `[035384143302_AdministratorAccess]`).
     Terraform findet das Profil nur, wenn es `[default]` heißt oder vorher `AWS_PROFILE` gesetzt wird:
     `$env:AWS_PROFILE="035384143302_AdministratorAccess"` (PowerShell) bzw. `export AWS_PROFILE=...` (Bash).
     In `~/.aws/config` ist nichts nötig, die Region steht in `01_provider.tf`.
  3. Die Credentials laufen nach einigen Stunden ab. Danach den Block im Portal neu kopieren.
  - Im Trainer-Terminal keine Teilnehmer-Variablen (`AWS_ACCESS_KEY_ID` usw.) gesetzt lassen,
    sie haben Vorrang vor `AWS_PROFILE`.
- Terraform in der Version, die in `src/*/01_provider.tf` gepinnt ist (aktuell `1.14.0`).
- Der S3-Bucket `bcxp-devops-iac-035384143302-remote-state` existiert. Er enthält den State der Shared Resources
  und wird nicht per Terraform verwaltet (Henne-Ei-Problem), sondern einmalig von Hand angelegt.

## Vor der Schulung

1. **Jahr prüfen**: Der State-Bucket der Teilnehmer trägt das Jahr im Namen
   (`bcxp-devops-iac-<jahr>-035384143302-remote-state`). Bei einem neuen Jahr anpassen in:
   - `src/shared-resources-do-not-change/02_state_bucket.tf`
   - `src/workdir/01_provider.tf`
   - lokal in `src/solution/01_provider.tf`
2. **Gemeinsame Infrastruktur ausrollen**:
   ```
   cd src/shared-resources-do-not-change
   terraform init
   terraform plan
   terraform apply
   ```
   Legt an: Netzwerk (Default-VPC, Internet Gateway, Route, Security Group), State-Bucket der Teilnehmer
   und den IAM-User `devops-iac-participants` mit Admin-Rechten und Access Key.
3. **Teilnehmer-Credentials abholen** und in die Folien übernehmen:
   ```
   terraform output -raw participant_credentials_powershell
   terraform output -raw participant_credentials_bash
   ```
   Alle Teilnehmer nutzen denselben Key.
4. **Repo prüfen**: `src/workdir/` ist im Ausgangszustand (State-Key `participants/maxi.musterfrau/...`, keine `02_ec2.tf`).

## Während der Schulung

- Jeder Teilnehmer ersetzt im State-Key `maxi.musterfrau` durch den eigenen Namen.
  So bekommt jeder seinen eigenen State, obwohl alle denselben AWS-Key nutzen.
- Die Teilnehmer räumen am Ende ihre Ressourcen mit `terraform destroy` in `src/workdir/` auf.

## Nach der Schulung

1. Prüfen, ob noch EC2-Instanzen von Teilnehmern laufen, und diese beenden.
2. Gemeinsame Infrastruktur abreißen:
   ```
   cd src/shared-resources-do-not-change
   terraform destroy
   ```
   Damit sind auch der Teilnehmer-User und sein Access Key gelöscht.
   Der State-Bucket der Teilnehmer wird samt Inhalt gelöscht (`force_destroy`),
   deshalb vorher sicherstellen, dass keine Teilnehmer-Ressourcen mehr laufen (Schritt 1).
   Danach lassen sie sich nicht mehr per Terraform abräumen.
