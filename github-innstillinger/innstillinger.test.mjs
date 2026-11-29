import assert from 'node:assert/strict'
import { readFileSync } from 'node:fs'
import { test } from 'node:test'
import { planleggPatch, sammenlign } from './innstillinger.mjs'

const fasit = JSON.parse(readFileSync(new URL('./fasit.json', import.meta.url), 'utf8'))
const identitet = { owner: 'navikt', repo: 'python-mal-2025', branch: 'main', rulesetIder: {} }

function plan(innstillinger) {
    const avvik = sammenlign(fasit, innstillinger)
    return { avvik, ...planleggPatch(fasit, { ...identitet, innstillinger, avvik }) }
}

const iSynk = {
    repo: { archived: false },
    teams: { datafolk: 'admin', appsec: 'pull', isoc: 'pull' },
    ...structuredClone(fasit),
}

test('fasiten sjekker ikke team, så patch fjerner ingen tilganger', () => {
    assert.equal('teams' in fasit, false)
    assert.deepEqual(plan(iSynk), { avvik: [], operasjoner: [], manuelle: [] })
})

test('avvik i sikkerhet og workflow-tillatelser rettes', () => {
    const resultat = plan({
        ...iSynk,
        sikkerhet: { ...iSynk.sikkerhet, vulnerability_alerts: false, secret_scanning_push_protection: 'disabled' },
        workflowPermissions: { default_workflow_permissions: 'write', can_approve_pull_request_reviews: false },
    })
    assert.deepEqual(resultat.operasjoner.map((o) => [o.metode, o.sti]), [
        ['PUT', '/repos/navikt/python-mal-2025/vulnerability-alerts'],
        ['PATCH', '/repos/navikt/python-mal-2025'],
        ['PUT', '/repos/navikt/python-mal-2025/actions/permissions/workflow'],
    ])
    assert.deepEqual(resultat.operasjoner[1].body, { security_and_analysis: { secret_scanning_push_protection: { status: 'enabled' } } })
    assert.deepEqual(resultat.operasjoner[2].body, { default_workflow_permissions: 'read', can_approve_pull_request_reviews: false })
})

test('arkiverte repoer endres ikke', () => {
    const resultat = plan({ ...iSynk, repo: { archived: true }, sikkerhet: { ...iSynk.sikkerhet, vulnerability_alerts: false } })
    assert.deepEqual(resultat.operasjoner, [])
    assert.equal(resultat.manuelle.length, 1)
})
