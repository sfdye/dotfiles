#!/bin/sh
#
# Homebrew
#
# This installs some of the common dependencies needed (or at least desired)
# using Homebrew.

# Check for Homebrew
if ! command -v brew >/dev/null 2>&1
then
  echo "  Installing Homebrew for you."

  # Homebrew's installer is a shell script. The old Ruby installer URLs
  # (including the Linuxbrew URL) no longer exist.
  installer=$(mktemp)
  trap 'rm -f "$installer"' 0 1 2 3 15
  curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o "$installer"
  /bin/bash "$installer"
fi

# A fresh install does not update the PATH of this shell. Account for the
# standard Homebrew locations on macOS and Linux before invoking brew.
if ! command -v brew >/dev/null 2>&1
then
  for brew_bin in /opt/homebrew/bin /usr/local/bin /home/linuxbrew/.linuxbrew/bin
  do
    if test -x "$brew_bin/brew"
    then
      PATH="$brew_bin:$PATH"
      export PATH
      break
    fi
  done
fi

if ! command -v brew >/dev/null 2>&1
then
  echo "  Homebrew installation completed, but brew could not be found in PATH." >&2
  exit 1
fi

if test "$(uname)" = "Darwin"
then
  # mas-cli
  brew install mas
fi

exit 0
