#! /bin/bash -eu
# This script is designed for developers who want to test their Dendrite code
# against Complement.
#
# It makes a Dendrite image which represents the current checkout,
# then downloads Complement and runs it with that image.
#
# Tests listed in complement-known-failures.toml are skipped ("fast mode"),
# so any failure is a regression.

# Make image
cd `dirname $0`/../..
DENDRITE_DIR=$(pwd)
docker build -t complement-dendrite -f build/scripts/Complement.Dockerfile .

# Download Complement
wget -N https://github.com/matrix-org/complement/archive/main.tar.gz
tar -xzf main.tar.gz

# Run the tests!
cd complement-main
COMPLEMENT_BASE_IMAGE=complement-dendrite:latest \
COMPLEMENT_HOMESERVER=dendrite \
COMPLEMENT_KNOWN_FAILURES="$DENDRITE_DIR/complement-known-failures.toml" \
COMPLEMENT_SKIP_KNOWN_FAILURES=1 \
  go test -v -count=1 ./tests/...
