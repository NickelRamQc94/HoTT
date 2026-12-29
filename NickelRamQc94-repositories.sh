#!/usr/bin/env bash
set -euo pipefail

owner="NickelRamQc94"
repositories=(
  "4th-W-O"
  "ai-research-diffusion-concentration2"
  "AlphaDeal-Parallelodoxe-Nickel-David-Grenier-"
  "Alternative-tu-vas-voir-ce-P-tain-de-message-"
  "Awesome_GPT_Super_Prompting"
  "Baptized-AI-Junior-Willow-Nickel-R-jean-Gemini-David-Grok-Meta-DeepSeek-PinnochIA-Qwen-C-IA-Grenier"
  "bitnet.c"
  "BlocBuster-IntraNetFamilya"
  "ca"
  "Cataplasma-Propulsion-Project"
  "chat-ui"
  "CIAs-ACM-MoE4-RetroAct-Memory"
  "cicada3301"
  "CLi"
  "Darkgpt.ai"
  "deer-flow"
  "desafios"
  "desktop-tutorial"
  "Deuxieme-truc"
  "docsite"
  "ecosystem-index-nexus"
  "Follow"
  "Gemini-CLI-UI"
  "Gemini-Jr-Nickel"
  "Golden-Axe-Theory"
  "Grenier-dit-Trudel"
  "grok-skills-nickalexandrin-azimut"
  "HDR-HoTT-etudes-de-recherches-sur-evolution-biologique-et-observation-difference-cerveau"
  "IPDCP"
  "JGNL-SKU"
  "Math"
  "Memoire-Chrome-Active"
  "nickel-creative-ecosystem"
  "Nickel-David-Grenier-"
  "Nickel-David-Grenier-OoSK"
  "Note"
  "NvickeliOs-PinnochIA"
  "OoSK-vs-OpenAI"
  "penguins-eda-python"
  "Pictures"
  "qwen-remote-workspace"
  "qwen-skills-nickalexandrin-azimut"
  "QwenPaw"
  "Raw-script-leaking-pots"
  "roi-phenonanimal-parallelodoxe-oosk"
  "ShadowGPT"
  "SKU"
  "system_prompts_leaks"
  "system_prompts_leaks2"
  "TechDebtMCP"
  "Tout-les-liens-et-Contenus-"
  "userscripts-NDG"
  "When-you-do-Know-about-les-mots-and-surtout-when-You-precisement-the-fudge-know-to-played-jeu-d-mot"
  "Yooooo-my-Boylt-look-at-this"
)

if [[ "${#repositories[@]}" -ne 54 ]]; then
  printf 'Expected 54 repositories, found %s\n' "${#repositories[@]}" >&2
  exit 1
fi

mode="${1:---list}"
destination="${2:-./${owner}-repositories}"

case "$mode" in
  --list)
    for repo in "${repositories[@]}"; do
      printf '%s\n  https://github.com/%s/%s\n  https://github.com/%s/%s.git\n' \
        "$repo" "$owner" "$repo" "$owner" "$repo"
    done
    ;;
  --clone)
    if ! command -v git >/dev/null 2>&1; then
      echo "git is required to clone repositories." >&2
      exit 1
    fi
    mkdir -p "$destination"
    failures=0
    for repo in "${repositories[@]}"; do
      target="${destination%/}/$repo"
      if [[ -d "$target/.git" ]]; then
        printf 'Already cloned, skipping: %s\n' "$repo"
      elif [[ -e "$target" ]]; then
        printf 'Destination exists and is not a Git repository: %s\n' "$target" >&2
        failures=$((failures + 1))
      elif ! git clone "https://github.com/${owner}/${repo}.git" "$target"; then
        printf 'Clone failed: %s\n' "$repo" >&2
        failures=$((failures + 1))
      fi
    done
    if [[ "$failures" -gt 0 ]]; then
      printf '%s clone(s) failed.\n' "$failures" >&2
      exit 1
    fi
    ;;
  *)
    printf 'Usage: %s [--list | --clone [destination-directory]]\n' "$0" >&2
    exit 2
    ;;
esac
