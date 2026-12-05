#!/usr/bin/env bash

echo "<--- installing VirtualBox... --->"

sudo dnf -y install \
  VirtualBox \
  akmod-VirtualBox \
  "kernel-devel-$(uname -r)"

sudo akmods --force --kernels "$(uname -r)"

sudo systemctl enable --now vboxdrv
sudo modprobe vboxdrv

sudo usermod -aG vboxusers "$USER"