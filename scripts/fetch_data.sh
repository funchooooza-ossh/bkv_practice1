#!/usr/bin/env bash
set -euo pipefail

urlencode_url() {
  local raw="$1"
  local i char out=""
  local old_lc="${LC_ALL:-}"

  export LC_ALL=C
  for (( i = 0; i < ${#raw}; i++ )); do
    char="${raw:i:1}"
    case "$char" in
      ' ')
        out+='%20'
        ;;
      [a-zA-Z0-9.~_/-] | ':' | '/' | '?' | '#' | '[' | ']' | '@' | '!' | '$' | '&' | "'" | '(' | ')' | '*' | '+' | ',' | ';' | '=' | '%')
        out+="$char"
        ;;
      *)
        out+=$(printf '%%%02X' "'$char")
        ;;
    esac
  done

  if [[ -n "$old_lc" ]]; then
    export LC_ALL="$old_lc"
  else
    unset LC_ALL
  fi

  printf '%s\n' "$out"
}

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

set -a
# shellcheck disable=SC1091
source "${ROOT_DIR}/.env"
set +a

if [[ -z "${BKV_DATA_BASE:-}" ]]; then
  echo "Ошибка: переменная BKV_DATA_BASE не задана в .env" >&2
  exit 1
fi

DATA_DIR="${ROOT_DIR}/assets/data"
mkdir -p "${DATA_DIR}"

download() {
  local url="$1"
  local output="$2"

  if [[ -s "${output}" ]]; then
    echo "Уже скачано: ${output}"
    return 0
  fi

  local encoded
  encoded="$(urlencode_url "${url}")"
  mkdir -p "$(dirname "${output}")"
  echo "Скачиваем: ${url}"
  curl -fL --retry 3 --progress-bar "${encoded}" -o "${output}"
  test -s "${output}"
}

for file in ${TASK_DATA_FILES:-}; do
  download "${BKV_DATA_BASE}/${file}" "${DATA_DIR}/${file}"
done

if [[ -n "${TASK_README_URL:-}" ]]; then
  download "${TASK_README_URL}" "${DATA_DIR}/task_readme.txt"
fi

echo "Данные находятся в ${DATA_DIR}"
