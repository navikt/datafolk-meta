# Instruksjoner for datafolk-meta

Alle repoene i `.meta.yaml` er sjekket ut i `./<repo>` under datafolk-meta. Les dem der.

## Sandkassen

- Les tilstand på GitHub (arkivstatus, innstillinger, Pages, workflow-kjøringer) med GitHub MCP-verktøyene. `gh` er blokkert i sandkassen.

## Python

Bruk uv til Python-avhengigheter, med `pyproject.toml` og `uv.lock`. Det gjelder også Dockerfiler og Dependabot (`package-ecosystem: "uv"`). `requirements.txt` sjekkes ikke inn. Lint med prek og ruff. Se `python-mal-2025` for oppsettet.

## Workflows

Lås actions til en commit-SHA med versjonen som kommentar, for eksempel `actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1`. Dette gjelder også barnerepoene.

## Språk

Skriv README og annen dokumentasjon etter klarspråk-prinsippene.

## Commits

Følg [gitmoji-commit](.github/skills/gitmoji-commit/SKILL.md) når du skriver commit-meldinger, committer eller squasher commits.

## Skills

Disse startes eksplisitt av brukeren:

- [grill-me](.github/skills/grill-me/SKILL.md): grundig utspørring av en plan eller et design. Bruker [grilling](.github/skills/grilling/SKILL.md).
- [implement](.github/skills/implement/SKILL.md): implementerer en spec eller en oppgave i repoet den gjelder. Bruker [tdd](.github/skills/tdd/SKILL.md) og avslutter med [gitmoji-commit](.github/skills/gitmoji-commit/SKILL.md).
- [retro](.github/skills/retro/SKILL.md): retrospektiv etter en økt. Foreslår forbedringer i agentens miljø, for eksempel navigasjon og automatiske sjekker. Bruker [writing-for-agents](.github/skills/writing-for-agents/SKILL.md).

[grilling](.github/skills/grilling/SKILL.md), [tdd](.github/skills/tdd/SKILL.md), [codebase-design](.github/skills/codebase-design/SKILL.md), [writing-for-agents](.github/skills/writing-for-agents/SKILL.md), [readme](.github/skills/readme/SKILL.md) og [gitmoji-commit](.github/skills/gitmoji-commit/SKILL.md) kan agenten også starte selv.
