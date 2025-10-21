#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC_UI="${SCRIPT_DIR}/main/ui"
SRC_DIRS=("screens" "components" "fonts")
SRC_FILES=("ui.c" "ui.h" "ui_helpers.c" "ui_helpers.h" "ui_events.h" "ui_events.c")
GEN_DIR=${GEN_DIR:-"$1"}

echo "Check gen dir"
if [ ! -d "${GEN_DIR}" ]; then
  echo "Error GEN_DIR : ${GEN_DIR} is not a directory"
fi

echo "remove old files"
for dir in "${SRC_DIRS[@]}"; do
  rm -rf "${SRC_UI}/$dir"
done
for file in "${SRC_FILES[@]}"; do
  rm -rf "${SRC_UI}/$file"
done

echo "copy new files"

for dir in "${SRC_DIRS[@]}"; do
  cp -r -v "${GEN_DIR}/$dir" "${SRC_UI}/$dir"
done

for file in "${SRC_FILES[@]}"; do
  cp -v "${GEN_DIR}/$file" "${SRC_UI}/$file"
done

echo "Done"