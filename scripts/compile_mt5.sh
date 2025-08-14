#!/usr/bin/env bash
# Compile all .mq5 files in a directory using MetaTrader 5 MetaEditor.
# Usage: METAEDITOR_PATH=/path/to/MetaEditor64.exe ./compile_mt5.sh [source_dir]
# If run on Linux and wine is available, it will use wine to execute MetaEditor.

set -e

# Directory containing .mq5 source files (default: current directory)
SRC_DIR="${1:-.}"

if [[ -z "$METAEDITOR_PATH" ]]; then
    echo "Error: METAEDITOR_PATH environment variable not set." >&2
    echo "Set it to the path of MetaEditor64.exe." >&2
    exit 1
fi

# Determine how to invoke MetaEditor
if command -v wine >/dev/null 2>&1; then
    COMPILER_CMD=(wine "$METAEDITOR_PATH")
else
    COMPILER_CMD=("$METAEDITOR_PATH")
fi

shopt -s nullglob
for file in "$SRC_DIR"/*.mq5; do
    echo "Compiling $file"
    "${COMPILER_CMD[@]}" /compile:"$file" /log:"${file%.mq5}.log"
done
