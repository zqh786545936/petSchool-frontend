#!/bin/bash
FLUTTER_CMD=""
if command -v flutter &> /dev/null; then
  FLUTTER_CMD="flutter"
elif [ -f "/opt/homebrew/bin/flutter" ]; then
  FLUTTER_CMD="/opt/homebrew/bin/flutter"
elif [ -f "$HOME/development/flutter/bin/flutter" ]; then
  FLUTTER_CMD="$HOME/development/flutter/bin/flutter"
elif [ -f "$HOME/flutter/bin/flutter" ]; then
  FLUTTER_CMD="$HOME/flutter/bin/flutter"
elif [ -f "$HOME/.fvm/default/bin/flutter" ]; then
  FLUTTER_CMD="$HOME/.fvm/default/bin/flutter"
elif [ -f "/Applications/flutter/bin/flutter" ]; then
  FLUTTER_CMD="/Applications/flutter/bin/flutter"
fi

if [ -n "$FLUTTER_CMD" ]; then
  echo "Found flutter at $FLUTTER_CMD"
  $FLUTTER_CMD create .
else
  echo "Flutter not found."
fi
