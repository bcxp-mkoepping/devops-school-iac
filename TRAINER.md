# Trainer-Anleitung

Vorbereitung, Durchführung und Abbau der Schulungsumgebung für den IaC-Teil.
Die wiederkehrenden Befehle liegen als Rezepte im `justfile`, `just` zeigt alle an.

## Voraussetzungen

- Terraform in der Version, die in `src/*/01_provider.tf` gepinnt ist (aktuell `1.14.0`).
- [AWS CLI v2](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html) und [just](https://github.com/casey/just).
- Der S3-Bucket `bcxp-devops-iac-035384143302-remote-state` existiert. Er enthält den State der Shared Resources
  und wird nicht per Terraform verwaltet (Henne-Ei-Problem), sondern wurde einmalig von Hand angelegt.

## Zugang zum AWS-Account

Trainer arbeiten mit eigenen Admin-Credentials über SSO, nicht mit dem Teilnehmer-Key.
Portal: https://bettercallpaul.awsapps.com/start/#/

### Einmalig: SSO-Profil einrichten

`just sso-setup` fragt interaktiv ab:

| Frage | Antwort |
|---|---|
| SSO session name | `devops-iac` |
| SSO start URL | `https://bettercallpaul.awsapps.com/start` |
| SSO region | Region des Identity Centers (noch zu prüfen, vermutlich `eu-central-1`) |
| SSO registration scopes | Vorgabe übernehmen |
| Account / Rolle | Im Browser bzw. der Liste den Account `035384143302` und die Admin-Rolle wählen |
| CLI default client Region | `eu-central-1` |
| CLI default output format | Vorgabe übernehmen |

Das Profil heißt `devops-iac` und wird in `~/.aws/config` gespeichert.

### Vor jeder Sitzung

```
just login     # öffnet den Browser, gilt einige Stunden
just whoami    # prüfen, dass der richtige Account verwendet wird
```

Die `just`-Rezepte setzen `AWS_PROFILE=devops-iac` selbst. Für direkte `terraform`-Aufrufe im Terminal
vorher `$env:AWS_PROFILE="devops-iac"` (PowerShell) bzw. `export AWS_PROFILE=devops-iac` (Bash) setzen.

Im Trainer-Terminal keine Teilnehmer-Variablen (`AWS_ACCESS_KEY_ID` usw.) gesetzt lassen,
sie haben Vorrang vor `AWS_PROFILE`.

### Alternative ohne AWS CLI

Im Portal beim Account auf "Access keys" klicken und die Umgebungsvariablen ins Terminal kopieren.
Sie laufen nach einigen Stunden ab.

## Vor der Schulung

1. **Jahr prüfen**: Der State-Bucket der Teilnehmer trägt das Jahr im Namen
   (`bcxp-devops-iac-<jahr>-035384143302-remote-state`). Bei einem neuen Jahr anpassen in:
   - `src/shared-resources-do-not-change/02_state_bucket.tf`
   - `src/workdir/01_provider.tf`
   - lokal in `src/solution/01_provider.tf`
2. **Gemeinsame Infrastruktur ausrollen**: `just shared-plan` prüfen, dann `just shared-apply`.
   Legt an: Netzwerk (Default-VPC, Internet Gateway, Route, Security Group), State-Bucket der Teilnehmer
   und den IAM-User `devops-iac-participants` mit Admin-Rechten und Access Key.
3. **Teilnehmer-Credentials abholen** mit `just credentials` und in die Folien übernehmen.
   Alle Teilnehmer nutzen denselben Key.
4. **Repo prüfen**: `src/workdir/` ist im Ausgangszustand (State-Key `participants/maxi.musterfrau/...`, keine `02_ec2.tf`).

## Während der Schulung

- Jeder Teilnehmer ersetzt im State-Key `maxi.musterfrau` durch den eigenen Namen.
  So bekommt jeder seinen eigenen State, obwohl alle denselben AWS-Key nutzen.
- Die Teilnehmer räumen am Ende ihre Ressourcen mit `terraform destroy` in `src/workdir/` auf.

## Nach der Schulung

1. Prüfen, ob noch EC2-Instanzen von Teilnehmern laufen, und diese beenden.
2. Gemeinsame Infrastruktur abreißen mit `just shared-destroy`.
   Damit sind auch der Teilnehmer-User und sein Access Key gelöscht.
   Der State-Bucket der Teilnehmer wird samt Inhalt gelöscht (`force_destroy`),
   deshalb vorher sicherstellen, dass keine Teilnehmer-Ressourcen mehr laufen (Schritt 1).
   Danach lassen sie sich nicht mehr per Terraform abräumen.
