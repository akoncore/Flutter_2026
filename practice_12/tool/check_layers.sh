#!/bin/sh
# Prints the files that break the layer rule. No output = the rule holds.
# main.dart is excluded: as the composition root it creates the http.Client.
cd "$(dirname "$0")/.." || exit 1
bad=$(
  grep -rl "package:http" lib/ | grep -v -e core/api -e _repository.dart -e '^lib/main.dart$'
  grep -rl "package:flutter/material" lib/ | grep -e _model.dart -e _repository.dart -e core/api
)
[ -z "$bad" ] && exit 0
echo "$bad"
exit 1
