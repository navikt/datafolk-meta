---
name: readme
description: Bruk når du skriver eller gjennomgår en README, eller vurderer å oppdatere README som del av en kodeendring. Hold repoets formål og bruk på overordnet nivå.
---

# README på overordnet nivå

README gir leseren oversikt over hva repoet er til, og hvordan det tas i bruk. Den er ikke en endringslogg eller en detaljert dokumentasjon av koden.

## Innhold og detaljnivå

- Beskriv hva repoet inneholder og hvem det er til, for eksempel en pakke, en mal, en bok eller en analyse.
- Forklar grovt hvor data kommer fra, og hvor resultatet havner, hvis det er relevant.
- Behold relevant informasjon om å komme i gang, kjøre koden og kontakte teamet.
- Bruk lenker til eksisterende detaljdokumentasjon når leseren trenger mer enn oversikten.

Funksjonsnavn, parametere, valideringsregler og andre tekniske detaljer hører ikke hjemme i README. Det gjør heller ikke akseptansekriterier, midlertidige forutsetninger eller status for en oppgave.

## Når koden endres

1. Les README og vurder om endringen påvirker hva repoet er til, hvordan det henger sammen med andre repoer, eller hvordan man kommer i gang.
2. Oppdater bare det som faktisk har endret seg på dette nivået. En kodeendring krever ikke i seg selv en README-endring.
3. La kode og tester beskrive detaljert oppførsel. Før akseptansekriterier og midlertidige forutsetninger i PR-en eller issuet som eier arbeidet.
4. Les diffen. Hver ny opplysning i README skal hjelpe leseren å forstå eller ta i bruk repoet, ikke forklare implementasjonen av den siste endringen.
