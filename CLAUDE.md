# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Is

A FHIR R4 Implementation Guide (IG) for the PreNUDGE platform — an Austrian research project that collects self-reported health data from apps and wearables. This IG defines how application providers deliver health indicator data (observations and questionnaire responses) to the PreNUDGE FHIR API.

Toolchain: **SUSHI** compiles FSH source into FHIR JSON, then the **HL7 FHIR IG Publisher** renders the full IG website.

## Build Commands

**Windows — run once (full build):**
```
_genonce.bat
```

**Prerequisites:** Java (≥17), Node.js + `fsh-sushi` (`npm install -g fsh-sushi`), and `input-cache/publisher.jar` (run `_updatePublisher.bat` to download).

The publisher auto-detects offline mode and skips terminology server calls (`-tx n/a`) when `tx.fhir.org` is unreachable.

**CI/CD:** GitHub Actions (`deploy.yaml`) runs on push/PR to `main`, publishes output to `HL7Austria/hl7austria.github.io`.

## Repository Structure

```
input/
  fsh/          FSH source — profiles, value sets, code systems, instances/examples
  maps/         FHIR StructureMaps (.map) — QuestionnaireResponse → Observation transforms,
                plus rules.json (which maps apply to which questionnaire) and a README.md explaining it
  pagecontent/  Markdown narrative pages (index, background, workflow, about, downloads)
  includes/     menu.xml, HTML fragments
  images/       IG graphics
  landing_page/ _index.yml for GitHub Pages landing (branch/date substituted by CI)
  ignoreWarnings.txt  Suppressed IG Publisher warnings (with explanations)
fsh-generated/  SUSHI output — do not edit manually
output/         IG Publisher output — do not edit manually
sushi-config.yaml  IG metadata, dependencies, pages, instanceOptions
ig.ini          Points publisher at the generated IG JSON and AT FHIR template
```

## FSH Conventions

**Profile hierarchy:** All observation profiles extend `AtPrenudgeObservation` (abstract) → `AtApsObservation` → FHIR `Observation`. All questionnaire profiles extend `AtPrenudgeQuestionnaire` (abstract).

**File naming pattern:** `at-prenudge-{domain}-{resourcetype}[-{variant}].fsh`
- `*-observation.fsh` — profile
- `*-observation-examples.fsh` — example instances
- `*-questionnaire.fsh` — questionnaire profile
- `*-questionnaire-response*.fsh` — questionnaire response profile + examples
- `*-valueset-*.fsh` / `*-codesystem-*.fsh` — terminology

**Required on every Observation:** `identifier` (1..*), `effectiveDateTime`, `issued`, `method` (bound to `AtPrenudgeValueSetMethodManualAutomated`).

**Questionnaire invariant:** Every top-level questionnaire item must have a sub-item whose `linkId` ends with `comment` and type is `string`.

**Questionnaire versions (#72):** every Questionnaire has its own semver `* version` (start 0.9.0), independent of the IG version; `sushi-config.yaml` sets `apply-version: false` so the IG Publisher keeps it. On any content change: raise the version (patch = wording, minor = optional additions or anything that needs a map change, major = changed/removed linkIds or answer codes, new required questions, changed meaning or scoring), update `* questionnaire = Canonical(Name|x.y.z)` in its QuestionnaireResponse examples, run `python scripts/questionnaire_versions.py table` and add a line to the history in `input/pagecontent/questionnaire-versions.md`. `python scripts/questionnaire_versions.py check [--base <target>/fsh-generated/resources]` (also CI: CheckQuestionnaireVersions) fails if content changed without a higher version; only before a version is deployed may a PR keep it, with the label `no-version-bump`. No copies of old questionnaire versions in the IG.

**`manualSliceOrdering: true`** is set in `sushi-config.yaml` — slices must be referenced by name, not index.

## StructureMaps

Maps in `input/maps/` transform `QuestionnaireResponse` → `Observation` server-side using [MaLaC-HD](https://gitlab.com/cdehealth/malac-hd): the transform service of the HAPI server (repo `hapi-fhir-jpaserver-prenudge`, folder `transform-service/`, ADR-012 in `prenudge-doc`) compiles them to Python at image build time and runs them for every new `QuestionnaireResponse`. 19 mapping maps for 17 questionnaires, plus two base maps: `QuestionnaireResponseToObservationBase` (status, method, identifier, `derivedFrom`, subject, `issued`; imported by 15 maps — `bmi`, `education`, `smoking` and `whooley` do not import it) and `SleepQualityBase` (imported by the three sleep-quality maps).

**`input/maps/rules.json` decides which maps apply.** A map never names its questionnaire, so every mapping map needs an entry there: `rules[]` with `id`, `match` (`resourceType`, `questionnaire` canonical URL as string or list; a `|version` suffix on the response is ignored) and `maps` (file names, all of them run and their results are merged). Do **not** list base maps or `imports` — the build derives them from the `imports "<url>"` lines (matched against `/// url`). A questionnaire without a map goes under `withoutMap` (documentation only). A map that is in no rule is silently never applied (the build only warns). Full description, how to add a map and how to test locally: `input/maps/README.md`.

- Adding a map or questionnaire: map file with `/// url` + `/// name` + `/// status`, rule in `rules.json`, example `QuestionnaireResponse` in `input/fsh`, commit message with issue number. Changing `linkId`s or answer codes of a questionnaire requires updating its map, otherwise observations come out as `dataAbsentReason = unknown`.
- Changes reach the server only via a new transform-service image (it clones this repo, `develop` by default, at build time).
- Known MaLaC-HD limitation: `Annotation.text` (markdown) cannot be mapped from a FHIR `string` source — note/comment mapping is currently disabled in blood glucose and similar maps.

## Contributing

Follow the [HL7 Austria Contribution Guide](https://github.com/HL7Austria/.github/blob/main/CONTRIBUTING.md). Key rules:

- **Commit messages** must start with the GitHub issue number: `#123 Add sleep observation profile`
- **Profile/file names** follow `[realm]-[use]-[domain]-[resourcetype]` — U.S. English, lowercase, no trademarks
- **Issues** use the templates in `.github/ISSUE_TEMPLATE/` (bug report / feature request) and must include Real Submitter, affected resources + version, and priority (Blocker → Trivial)
- **Ballot-derived issues** require a decision comment with Motion, Change Type, Ballot Weight code, and vote tally
- Discussions happen on the [Zulip TC-Austria channel](https://chat.fhir.org/#narrow/stream/179290-Austria) or TC FHIR conference calls

### Issue and PR workflow (JR team)

- **Every change has an IG issue.** If a change has none (e.g. it was driven by a Gitea ticket in prenudge-doc), create an IG issue in English first. Then reference the Gitea ticket as `Related:` in the issue and the commit body.
- **Branches:** `develop` is the integration branch. `main` is only for releases/ballots, via a PR from `develop`. CI-only fixes may go directly to `main`.
- **PRs target `develop`.** `Closes #x` does not auto-close issues on non-default branches. Close the issues manually after the merge, with a short comment that names the PR.
- **Small documentation or config changes** by the maintainer may be pushed directly to `develop`, but they still need an issue number in the commit message.
- **Review checklist:**
  1. Check against the metadata in `prenudge-health-profile`; the metadata is authoritative.
  2. Check the open issues in `jr-health/prenudge-health-profile`.
  3. Merge `develop` into the PR branch, push fixes to the PR branch, then merge with `gh pr merge N --merge`.
- **Local verification before merge** (do not wait for GitHub CI):
  - Text-only change: SUSHI.
  - Map touched: also MaLaC-HD, and regenerate the affected `validations/*.json`.
  - Profile, example or code change: also IG Publisher 3.0.11 with tx. Compare the QA error count with the previous build.
  - State in the PR which check ran.
- **Health-profile JSONs:** decisions go into HP issues, never into the JSON files. An empty `discussion` field means "settled".
- **Log:** record every issue and PR action in `doc/commented-issues.md`, newest first. Keep its partner summary ("Zusammenfassung für die Partner") up to date. The file is not committed.
- **Remote branches:** delete them after the merge (`git push origin --delete <branch>`).

## Links and Tools

GitHub: <https://github.com/HL7Austria/JoanneumResearch-PreNUDGE-AppData-R4>. Claude Code skills that help here: `/code-review` before merging, `/security-review` before pushing sensitive data-handling changes, `/simplify` after a feature works.

## Key Dependencies

- `hl7.at.fhir.elga.aps.r4: current` — Austrian ELGA APS profiles (parent of `AtPrenudgeObservation`)
- `hl7.fhir.uv.sdc: 3.0.0` — Structured Data Capture (SDC) for questionnaires

## APS/IPS-Kompatibilität & Terminologie

Wenn eine Messgröße bereits in **APS** (`hl7.at.fhir.elga.aps.r4`) oder **IPS** (`hl7.fhir.uv.ips`) definiert ist, wird das entsprechende Profil via **`$impose`** eingebunden. Die Codes (LOINC oder SNOMED CT) folgen aus dem referenzierten Profil — sie werden nicht separat in PräNUDGE festgelegt.

```
Messgröße in APS/IPS vorhanden?
  → Ja:  $impose auf das APS/IPS-Profil — Codes kommen aus dem Profil
  → Nein: SNOMED CT aus SNOMED_CT_Codierung_Gesamt_APCA.xlsx (Projekt-Share)
```

Für Messgrößen ohne APS/IPS-Äquivalent (z.B. Schlafqualität, Chronotyp, Wearable-Schrittzahl) ist SNOMED CT aus dem APCA-Codierungsdokument die Quelle.

Das Metadaten-Feld `aps-ips-compatible` in `prenudge-health-profile` zeigt an, ob für eine Observation ein APS/IPS-Profil existiert (Pflege durch Tech-Team, siehe Gitea Issue prenudge-health-profile#1).

## Suppressed Warnings

Entries in `input/ignoreWarnings.txt` suppress known false-positive IG Publisher errors about `QuestionnaireResponse` path validation in StructureMaps (R4 FML limitation where group input types are validated against declared type rather than passed element).

## Measurement Domains

Four primary (narrow-standardized) measurements: **Step count**, **Alcohol use**, **Quality of life** (WHOQOL-BREF), **Blood glucose**. Each domain has a profile + examples + questionnaire + questionnaire-response + value sets + a StructureMap. Additional measurements (sleep, nutrition, smoking, etc.) are in progress — see `input/pagecontent/index.md` for current status.
