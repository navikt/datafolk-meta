# Datafolk-meta

Samler repoene til team datafolk i én mappe med [meta](https://github.com/gitkb/meta). Hvert repo er fortsatt et eget Git-repo.

`.meta.yaml` lister uarkiverte repoer der `datafolk` er admin.

## Komme i gang

```sh
brew install jq gh just gitkb/tap/meta-cli
nais login
meta git clone git@github.com:navikt/datafolk-meta.git
```

Deretter bruker du Git som vanlig i hvert repo.

## Kommandoer

Kjør `just` for å se alle kommandoene. De vanligste:

```sh
just pull                   # hent endringer og vis nye commits
just list-changes           # vis upushede commits og lokale endringer
just prepush-review         # se over og push repo for repo
just oppdater-metaoppsett   # oppdater repolisten fra GitHub
just hent-repoer            # klon nye repoer
```

## GitHub-innstillinger

`just sjekk-innstillinger` sammenligner repoene med `github-innstillinger/fasit.json`. `just fiks-innstillinger` retter avvikene etter at du har bekreftet.

Ikke legg `teams`, `direkteSamarbeidspartnere` eller `rulesets` i fasiten uten å ta med alle som skal ha tilgang. Det som mangler i fasiten, blir fjernet.

## Henvendelser

Interne henvendelser kan sendes via Slack i kanalen #dataseksjonen-github.
