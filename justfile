# Installer just med `brew install just`.

[private]
default:
    @just --list --unsorted

# Hent endringer og vis nye commits siden forrige pull.
[group('Git')]
pull:
    @bash "{{ justfile_directory() }}/pull-and-describe.sh"

# Hent endringer uten commit-oversikt, utenom metarepoet.
[group('Git')]
pull-quiet:
    @meta -s --parallel --exclude . exec git pull --all --rebase --autostash

# Vis lokale endringer i alle repoene, inkludert metarepoet.
[group('Git')]
status:
    @meta --parallel exec git status --short

# Vis upushede commits og lokale endringer, inkludert metarepoet.
[group('Git')]
list-changes:
    @meta --parallel exec -- sh -c ' \
        set -eu; \
        status=$(git status --short); \
        if [ -n "$status" ]; then printf "Lokale endringer:\n%s\n" "$status"; fi; \
        if git rev-parse --verify "@{upstream}" >/dev/null 2>&1; then \
            commits=$(git --no-pager log --oneline "@{upstream}..HEAD"); \
            if [ -n "$commits" ]; then printf "Upushede commits:\n%s\n" "$commits"; fi; \
        else \
            printf "Ingen upstream konfigurert; kan ikke finne upushede commits.\n" >&2; \
        fi \
        '

# Vis upushede commits og spør før hvert repo pushes.
[group('Git')]
prepush-review:
    @meta --sequential --exclude . exec -- sh -c ' \
        set -eu; \
        if ! git rev-parse --verify "@{upstream}" >/dev/null 2>&1; then \
            printf "Ingen upstream konfigurert; hopper over push.\n" >&2; \
            exit 0; \
        fi; \
        commits=$(git --no-pager log --oneline "@{upstream}..HEAD"); \
        [ -n "$commits" ] || exit 0; \
        git --no-pager log --patch "@{upstream}..HEAD"; \
        printf "Pushe dette repoet? (y/N) "; \
        read -r answer; \
        if [ "$answer" = "y" ]; then git push; fi \
        '

# Vis åpne pull requests i alle repoene.
[group('Pull requests')]
list-prs:
    @meta --parallel --exclude . exec gh pr list \
        --json number,title,createdAt \
        --jq '.[] | "#\(.number) \(.title) (\(.createdAt[0:10]))"'

# Oppdater .meta.yaml og .gitignore med uarkiverte repoer datafolk er admin på.
[group('Verktøy')]
oppdater-metaoppsett:
    @sh "{{ justfile_directory() }}/oppdater_metaoppsett.sh"

# Klon nye repoer fra .meta.yaml.
[group('Verktøy')]
hent-repoer:
    @meta git clone-missing

# Vis GitHub-beskrivelsen til alle repoene.
[group('Verktøy')]
describe:
    @meta --parallel --exclude . exec gh repo view --json description -q .description

# Sjekk GitHub-innstillingene mot github-innstillinger/fasit.json. Endrer ingenting.
[group('GitHub-innstillinger')]
sjekk-innstillinger *repoer:
    @node "{{ justfile_directory() }}/github-innstillinger/innstillinger.mjs" sjekk {{ repoer }}

# Fiks avvik fra github-innstillinger/fasit.json. Viser endringene og spør først.
[group('GitHub-innstillinger')]
fiks-innstillinger *repoer:
    @node "{{ justfile_directory() }}/github-innstillinger/innstillinger.mjs" patch {{ repoer }}

# Vis GitHub-innstillingene til ett repo. Nyttig når fasiten skal utvides.
[group('GitHub-innstillinger')]
vis-innstillinger repo:
    @node "{{ justfile_directory() }}/github-innstillinger/innstillinger.mjs" vis {{ repo }}
