# Trainer-Anleitung

Vorbereitung, Durchführung und Abbau der Schulungsumgebung für den IaC-Teil.

## Voraussetzungen

- Admin-Zugang zum Schulungs-Account `035384143302` (eigene Credentials, nicht der Teilnehmer-Key).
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

## Offen

- Der State-Bucket der Teilnehmer ist nach der Schulung nicht leer (State-Dateien, Versionen),
  daher schlägt `terraform destroy` für ihn fehl. Entweder vorher leeren oder `force_destroy = true` setzen.
- Klären, wie die Umgebung bisher "geplättet" wird (manuell, aws-nuke, Account-Wechsel?) und hier dokumentieren.
