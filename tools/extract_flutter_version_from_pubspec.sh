#!/bin/bash
set -e

envman add --key FLUTTER_VERSION --value $(sed -nr "s/^  flutter\: (.+)/\1/p" pubspec.yaml)