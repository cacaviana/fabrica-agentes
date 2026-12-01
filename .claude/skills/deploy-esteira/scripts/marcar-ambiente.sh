#!/usr/bin/env bash
# Marca no Project do sistema em qual ambiente a issue está e comenta na issue.
# Uso: marcar-ambiente.sh <numero-project> <owner/repo> <issue> <DE|PP|PR> <versao>
set -euo pipefail
PROJ=$1; REPO=$2; ISSUE=$3; AMB=$4; VER=$5
OWNER=${REPO%%/*}
case "$AMB" in DE) NOME="Dev"; EMO="🧪";; PP) NOME="Aceitação"; EMO="🔎";; PR) NOME="Produção"; EMO="🚀";; *) echo "ambiente inválido" >&2; exit 1;; esac
URL="https://github.com/$REPO/issues/$ISSUE"
ITEM=$(gh project item-list "$PROJ" --owner "$OWNER" --format json -L 500 -q ".items[]|select(.content.url==\"$URL\")|.id")
[ -n "$ITEM" ] || ITEM=$(gh project item-add "$PROJ" --owner "$OWNER" --url "$URL" --format json -q .id)
PID=$(gh project view "$PROJ" --owner "$OWNER" --format json -q .id)
FIELD=$(gh project field-list "$PROJ" --owner "$OWNER" --format json -q '.fields[]|select(.name=="Ambiente")')
FID=$(jq -r .id <<< "$FIELD"); OPT=$(jq -r ".options[]|select(.name==\"$NOME\")|.id" <<< "$FIELD")
gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$FID" --single-select-option-id "$OPT" >/dev/null
if [ "$AMB" = PR ]; then
  ST=$(gh project field-list "$PROJ" --owner "$OWNER" --format json -q '.fields[]|select(.name=="Status")')
  SOPT=$(jq -r '.options[]|select(.name|test("Conclu"))|.id' <<< "$ST")
  [ -n "$SOPT" ] && gh project item-edit --id "$ITEM" --project-id "$PID" --field-id "$(jq -r .id <<< "$ST")" --single-select-option-id "$SOPT" >/dev/null
fi
gh issue comment "$ISSUE" --repo "$REPO" --body "$EMO **$VER** em **$NOME** ($AMB)." >/dev/null
echo "ok: $REPO#$ISSUE → $NOME ($VER)"
