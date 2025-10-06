#!/usr/bin/env bash
mkdir -p build
echo ''$(git log -1 --pretty=format:"%H")' '$(date) >> build/git_commit_version.txt
VERSIONS_FILE=lib/git_versions.dart
EXAMPLE_VERSIONS_FILE=lib/git_versions_example.dart
if [ ! -f "$VERSIONS_FILE" ]; then
    cp $EXAMPLE_VERSIONS_FILE $VERSIONS_FILE
fi
COMMIT=$(git log -1 --pretty=format:"%H")
OS="MACOS"
sed -i '' "/\/\*${OS}_VERSION/c\\
/\*${OS}_VERSION\*\/ const ${OS}_VERSION = \"$COMMIT\";" $VERSIONS_FILE
cp -r rust build/rust
cd build/rust

# building
cp target/epic_cash_wallet.h libepic_cash_wallet.h
# Build static library
cargo build --release --target aarch64-apple-darwin

# moving files to the macos project
inc=../../macos/include
libs=../../macos/libs

rm -rf ${inc} ${libs}

mkdir -p ${inc}
mkdir -p ${libs}

cp libepic_cash_wallet.h ${inc}
cp ../../rust/target/aarch64-apple-darwin/release/libepic_cash_wallet.a ${libs}