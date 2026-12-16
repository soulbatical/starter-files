#!/bin/sh
# Kopieert de starter files als references in de skills en bouwt de downloads.
# De .md-bestanden in standaard/ en tetra/ blijven de enige bron: draai dit na elke wijziging daarin.
set -eu
cd "$(dirname "$0")/.."
S=plugins/vca-standaard/skills; T=plugins/vca-tetra/skills
rm -rf $S/*/references $T/*/references
cp_ref() { mkdir -p "$2/references"; cp "$1" "$2/references/"; }
cp_ref standaard/PROJECT_SETUP.md $S/vca-idee-naar-bouwtaken
cp_ref standaard/PROJECT_SETUP.md $S/vca-bouwen-per-taak
cp_ref standaard/CODE_REVIEW.md   $S/vca-code-review
cp_ref tetra/PROJECT_SETUP.md     $T/vca-tetra-idee-naar-bouwtaken
cp_ref tetra/PROJECT_SETUP.md     $T/vca-tetra-bouwen-per-taak
cp_ref tetra/CODE_REVIEW.md       $T/vca-tetra-code-review
cp_ref tetra/OPDRACHT_CRM.md      $T/vca-tetra-opdracht-crm
cp_ref tetra/OPDRACHT_CRM_GEVORDERD.md $T/vca-tetra-opdracht-crm
rm -rf downloads && mkdir -p downloads
# vaste tijdstempel: dezelfde bron geeft byte-identieke zips
find plugins -exec touch -t 202601010000 {} +
for d in $S/* $T/*; do (cd "$(dirname "$d")" && zip -qrX "$OLDPWD/downloads/$(basename "$d").zip" "$(basename "$d")" -x '*.DS_Store'); done
for p in vca-standaard vca-tetra; do (cd plugins && zip -qrX "../downloads/$p-plugin.zip" "$p" -x '*.DS_Store'); done
ls downloads
