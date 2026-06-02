#!/bin/bash
# dotnet-sdk-8.0 is available natively in Ubuntu 24.04 apt repos
# install dev-dependencies
sudo apt-get update; \
  sudo apt-get -y install dotnet-sdk-8.0 git cmake build-essential libssl-dev pkg-config libboost-all-dev libsodium-dev libzmq5
(cd src/Miningcore && \
BUILDIR=${1:-../../build} && \
echo "Building into $BUILDIR" && \
dotnet publish -c Release --framework net8.0 -o $BUILDIR)