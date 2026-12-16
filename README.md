# Starter files

Materiaal dat cursisten meekrijgen en aan hun AI-assistent geven.

| Map | Voor wie | Inhoud |
|---|---|---|
| `standaard/` | projecten zonder framework: eigen Express-backend + Next.js + Supabase | `PROJECT_SETUP.md`, `CODE_REVIEW.md` |
| `tetra/` | projecten op Tetra (<https://tetrasaas.com>) | `PROJECT_SETUP.md`, `CODE_REVIEW.md`, `OPDRACHT_CRM.md` (oefenopdracht), `OPDRACHT_CRM_GEVORDERD.md` (Tetra verkennen en testen), `project-scaffolding/` (gegenereerd uit soulbatical/tetra; `create-tetra` zet dit al neer) |

Beide sets volgen hetzelfde werkproces als de cursus: **werkproces 1** (van idee naar bouwtaken, 7 stappen) en **werkproces 2** (bouwen per taak, 9 stappen: elke taak een eigen branch en PR, een tweede AI reviewt op de PR, je test zelf, en "af" is pas af als je het live hebt gezien). Is er geen GitHub-remote (geautomatiseerde omgeving), gebruik dan de minimale vervanging in `tetra/PROJECT_SETUP.md` §13: eigen branch, review in een nieuwe context, verdict in `docs/reviews/<branch>.md`. De stappen zijn geschreven als prompts voor de Claude Code app; het PRD staat in `docs/PRD.md`. Het verschil is de fundering. In `standaard/` bouwt de cursist auth, database-toegang en RLS zelf. In `tetra/` komt die laag uit Tetra en uit manifests, en controleert de review vooral of de cursist niet om Tetra heen bouwt.

De Tetra-versie beschrijft de werkwijze van `create-tetra` zoals die in december 2026 is (create-tetra 0.2: één browsergoedkeuring, installer start de lokale app; Node 24, manifests + `tetra manifest …`, `tetra blocks`/`how`/`intake`, tetra-core 0.34). Verandert die, dan loopt de tekst achter.

Deze repo is de enige bron van de starter files. Wijzigingen aan `tetra/project-scaffolding/` gaan via soulbatical/tetra (`scripts/export-starter-scaffolding.mjs`).

## Als skills installeren

Dezelfde inhoud staat ook als skills in deze repo, gebundeld in twee plugins (`plugins/vca-standaard`, `plugins/vca-tetra`). De repo is daarmee een plugin-marketplace (`.claude-plugin/marketplace.json`, naam `vibecodingacademy`).

| Waar | Hoe |
|---|---|
| Claude Code | `/plugin marketplace add soulbatical/starter-files`, daarna `/plugin install vca-tetra@vibecodingacademy` (of `vca-standaard@vibecodingacademy`) |
| Claude Desktop / claude.ai (als je account eigen marketplaces toestaat) | Customize → Plugins → Add marketplace → `soulbatical/starter-files` |
| Losse skill | Customize → Skills → Upload a skill, met een zip uit `downloads/` (Code execution moet aan staan) |

| Plugin | Skills |
|---|---|
| `vca-standaard` | `vca-idee-naar-bouwtaken` (werkproces 1), `vca-bouwen-per-taak` (werkproces 2), `vca-code-review` |
| `vca-tetra` | `vca-tetra-idee-naar-bouwtaken`, `vca-tetra-bouwen-per-taak`, `vca-tetra-code-review`, `vca-tetra-opdracht-crm` |

De `.md`-bestanden in `standaard/` en `tetra/` blijven de enige bron. De skills nemen ze als `references/` mee. Draai na elke wijziging `sh scripts/build-skills.sh`; dat kopieert ze opnieuw en bouwt `downloads/`. Verhoog bij een inhoudelijke wijziging `version` in de `plugin.json` van de plugin, zodat gebruikers de update krijgen.

## Licentie

© 2026 Vibe Coding Academy. De starter files en skills vallen onder [CC BY-ND 4.0](https://creativecommons.org/licenses/by-nd/4.0/deed.nl): gebruiken mag, ook commercieel; ongewijzigd delen alleen met vermelding van Vibe Coding Academy; aangepaste versies mag je voor jezelf maken, maar niet verspreiden. Als cursist mag je de bestanden in je eigen project kopiëren, aanpassen en meecommitten, ook in een openbare repository. `tetra/project-scaffolding/` valt onder de licentie van Tetra. Zie [LICENSE](LICENSE).

Meer leren? Bekijk de trainingen van Vibe Coding Academy op <https://vibecodingacademy.nl/cursussen>, zoals Claude Code voor beginners, Claude Code voor gevorderden, Claude voor professionals en Je eerste AI-agent — ook incompany voor teams.
