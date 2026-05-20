#!/bin/bash

# Check code style
dart format --set-exit-if-changed .

# Analyze
flutter analyze

# Tests
flutter test
