#! /bin/bash

THIS_SCRIPT=$(realpath "$0")
THIS_SCRIPT_DIR=$(dirname "$THIS_SCRIPT")
TOP_DIR="${THIS_SCRIPT_DIR}/.."

set -e -o pipefail

if [ -z "${KOSBUILD_VERSION}" ]; then
  echo "check release version is for release builds, KOSBUILD_VERSION must be defined"
  exit 1
fi

# Upgrade the version for the ui builds
cd "${TOP_DIR}/thermostat/ui"
npm ci
npx nx run-many --target=version --args=--ver="${KOSBUILD_VERSION}"

# Upgrade the version of the java builds
cd "${TOP_DIR}"
mvn versions:set -DnewVersion="${KOSBUILD_VERSION}" -DgenerateBackupPoms=false

exit 0