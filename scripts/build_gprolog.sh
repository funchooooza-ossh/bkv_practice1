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

if [[ -z "${GPROLOG_SOURCES:-}" ]]; then
  echo "Ошибка: переменная GPROLOG_SOURCES не задана в .env" >&2
  exit 1
fi

GPROLOG_ROOT="${ROOT_DIR}/assets/gprolog"
SOURCE_DIR="${GPROLOG_ROOT}/source"
INSTALL_DIR="${GPROLOG_ROOT}/install"
ARCHIVE_PATH="${GPROLOG_ROOT}/gprolog.tar.gz"

if [[ -x "${INSTALL_DIR}/bin/gplc" && -x "${INSTALL_DIR}/bin/gprolog" ]]; then
  echo "GNU Prolog уже собран: ${INSTALL_DIR}"
  exit 0
fi

mkdir -p "${GPROLOG_ROOT}"

echo "[1/4] Скачиваем исходники GNU Prolog..."
ENCODED_URL="$(urlencode_url "${GPROLOG_SOURCES}")"
curl -fL --retry 3 --progress-bar "${ENCODED_URL}" -o "${ARCHIVE_PATH}"

echo "[2/4] Распаковываем архив..."
rm -rf "${SOURCE_DIR}"
mkdir -p "${SOURCE_DIR}"
tar -xzf "${ARCHIVE_PATH}" -C "${SOURCE_DIR}" --strip-components=1

echo "[3/4] Конфигурируем и собираем GNU Prolog..."
cd "${SOURCE_DIR}/src"
./configure \
  --with-install-dir="${INSTALL_DIR}" \
  --without-links-dir \
  --without-doc-dir \
  --without-html-dir \
  --without-examples-dir \
  --disable-linedit \
  --with-c-flags="-O2 -std=gnu99 -fcommon -fno-strict-aliasing -Wno-char-subscripts"
make -j"$(nproc)"

echo "[4/4] Устанавливаем GNU Prolog в ${INSTALL_DIR}..."
make install

test -x "${INSTALL_DIR}/bin/gplc"
test -x "${INSTALL_DIR}/bin/gprolog"

echo "Готово!"
echo "gprolog: ${INSTALL_DIR}/bin/gprolog"
echo "gplc:    ${INSTALL_DIR}/bin/gplc"
