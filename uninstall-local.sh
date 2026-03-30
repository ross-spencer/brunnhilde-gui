#!/bin/bash

# exit on error and treat unset vars as errors.
# optinally add x, e.g. `set -eux` to observe execution.
set -eu

###################################################
### INITIALIZE VARIABLES AND REMOVE INSTALL DIR ###
###################################################

install_dir=~/.local/bin/brunnhilde-gui
desktop_file=~/.local/share/applications/BrunnhildeGUI.desktop

if [ -d "$install_dir" ]; then
   echo "removing $install_dir..."
   rm -rf "$install_dir"
fi

if [ -f "$desktop_file" ]; then
   echo "removing $install_dir..."
   rm -rf "$desktop_file"
fi

echo "successfully uninstalled Bruunhilde-GUI!"
echo
