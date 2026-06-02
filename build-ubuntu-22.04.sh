#!/bin/bash
# dotnet 8 is available in Ubuntu 22.04 via Microsoft feed or apt
# install dev-dependencies
sudo apt-get update; \
  sudo apt-get -y install dotnet-sdk-8.0 git cmake build-essential libssl-dev pkg-config libboost-all-dev libsodium-dev libzmq5
(cd src/Miningcore && \
BUILDIR=${1:-../../build} && \
echo "Building into $BUILDIR" && \
dotnet publish -c Release --framework net8.0 -o $BUILDIR)