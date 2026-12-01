#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

# --static leaves out the tests against the installed Zygor viewers (not available in CI).
static=false
if [[ ${1-} == --static ]]; then static=true; shift; fi
wow=${1:-/home/norushflow/Games/World of Warcraft}
toc=ZygorForeverSkin.toc
command -v luajit >/dev/null || { echo 'LuaJIT fehlt.' >&2; exit 1; }
grep -Fxq '## Interface: 120105, 120107, 16001' "$toc"
[[ $(grep -c '^## Interface:' "$toc") == 1 ]]
grep -Fxq '## OptionalDeps: ZygorGuidesViewer, ZygorGuidesViewerForever, ZygorRetailSkin, NoRushFlow, ElvUI, EllesmereUI' "$toc"
grep -Fxq '## X-Curse-Project-ID: 1804033' "$toc"
grep -Fxq '## X-Wago-ID: j6jAexNR' "$toc"
[[ $(grep -Ec '^## (X-Curse-Project-ID|X-Wago-ID):' "$toc") == 2 ]] ||
    { echo 'Doppelte Projekt-Metadaten in der TOC.' >&2; exit 1; }
awk -v addon='ZygorForeverSkin' -v notes='RELEASE_NOTES.md' \
    -v required='CLAUDE.md RELEASE_NOTES.md branding tests tools TEMP dist Media/Expressway.ttf Media/MORPHEUS.TTF' '
    BEGIN { split(required, paths); for (i in paths) allowed[paths[i]]=1 }
    /^package-as:/ { if (NF != 2 || $2 != addon) exit 1; names++; next }
    /^manual-changelog:[[:space:]]*$/ { manual++; next }
    /^[[:space:]]+filename:/ { if (NF != 2 || $2 != notes) exit 1; filenames++; next }
    /^[[:space:]]+markup-type:/ { if (NF != 2 || $2 != "markdown") exit 1; markup++; next }
    /^ignore:[[:space:]]*$/ { ignore++; next }
    /^[[:space:]]+- / && ignore { if (NF != 2 || !allowed[$2] || seen[$2]++) exit 1; next }
    /^[[:space:]]*(#.*)?$/ { next }
    { exit 1 }
    END {
        if (names != 1 || manual != 1 || filenames != 1 || markup != 1 || ignore != 1) exit 1
        for (i in paths) if (!seen[paths[i]]) exit 1
    }
' .pkgmeta || { echo 'Ungültige CurseForge-Paketkonfiguration.' >&2; exit 1; }
if ! grep -Fxq '## IconTexture: Interface\AddOns\ZygorForeverSkin\Media\Icon.tga' "$toc" || [[ ! -s Media/Icon.tga ]]; then
    echo 'IconTexture fehlt in der TOC oder die zugehörige Icon-Datei fehlt.' >&2
    exit 1
fi
if grep -Ei '^##[[:space:]]*(Dependencies|RequiredDeps|SavedVariables(PerCharacter)?):' "$toc"; then
    echo 'Unerwartete Abhängigkeit oder SavedVariables in der TOC.' >&2
    exit 1
fi

mapfile -t runtime < <(awk 'NF && $1 !~ /^#/ {print}' "$toc")
if [[ ${runtime[*]} != 'Style.lua Theme.lua Core.lua' ]]; then
    echo 'Unerwartete TOC-Ladereihenfolge.' >&2
    exit 1
fi
luajit - "${runtime[@]}" tests/test_skin.lua <<'LUA'
for _, path in ipairs(arg) do assert(loadfile(path)) end
LUA
if $static; then
    printf 'ZygorForeverSkin static checks OK (%s runtime files, Zygor tests skipped)\n' "${#runtime[@]}"
    exit 0
fi
for client in retail forever; do
    if [[ $client == retail ]]; then zygor=ZygorGuidesViewer; interface=120105
    else zygor=ZygorGuidesViewerForever; interface=16001; fi
    zyg="$wow/_${client}_/Interface/AddOns/$zygor"
    zygortoc="$zyg/$zygor.toc"
    [[ -f $zygortoc ]] || { printf 'Zygor-Referenz fehlt: %s\n' "$zygortoc" >&2; exit 1; }
    installed_interface=$(awk '/^## Interface:/ {sub(/\r$/, ""); print $3; exit}' "$zygortoc")
    [[ $installed_interface == "$interface" || ( $client == retail && $installed_interface == 120107 ) ]] || { echo "Interface passt nicht: $client" >&2; exit 1; }
    luajit tests/test_skin.lua "$zyg" "$client"
done
printf 'ZygorForeverSkin OK (Retail + Forever, %s Laufzeitdateien)\n' "${#runtime[@]}"
