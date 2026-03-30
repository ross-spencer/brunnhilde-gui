#!/bin/bash

# exit on error and treat unset vars as errors.
# optinally add x, e.g. `set -eux` to observe execution.
set -eu

###################################################
### INITIALIZE VARIABLES AND CREATE INSTALL DIR ###
###################################################

install_dir=~/.local/bin/brunnhilde-gui
desktop_file=~/.local/share/applications/BrunnhildeGUI.desktop

venv="$install_dir/brunnhilde-venv"
python_bin="$venv/bin/python"

launch_path="$install_dir/launch.sh"

if [ -d "$install_dir" ]; then
   rm -rf "$install_dir"
fi

echo "creating $install_dir..."
mkdir "$install_dir"

###################
### CREATE VENV ###
###################

echo "creating virtual environment..."
python3 -m venv "$venv"
$venv/bin/python -m pip install pyqt5

######################
### COPY GUI FILES ###
######################

echo "copying gui files..."
cp design.py "$install_dir"
cp design.ui "$install_dir"
cp icon.png "$install_dir"
cp main.py "$install_dir"

##########################
### CREATE LAUNCH FILE ###
##########################

echo "creating launch file $launch_path..."
tmp_launch="/tmp/launch.sh"
touch "$tmp_launch"
echo "#!/bin/bash" >> "$tmp_launch"
echo "install_dir=$install_dir" >> "$tmp_launch"
echo "$python_bin" "$install_dir/main.py" >> "$tmp_launch"

mv "$tmp_launch" "$launch_path"

###########################
### CREATE DESKTOP FILE ###
###########################

echo "creating desktop file $desktop_file..."
if [ -f "$desktop_file" ]; then
   rm -rf "$desktop_file"
fi

touch "$desktop_file"
echo "[Desktop Entry]" >> "$desktop_file"
echo "Type=Application" >> "$desktop_file"
echo "Name=Brunnhilde GUI" >> "$desktop_file"
echo "Exec=$launch_path" >> "$desktop_file"
echo "Icon=$install_dir/icon.png" >> "$desktop_file"
echo "Categories=Forensics and Reporting" >> "$desktop_file"

##################################
### SET DESKTOP FILE OWNERSHIP ###
##################################

echo "setting permissions for launch and desktop file..."
GROUP=$(id -gn)
chown $USER:$GROUP "$desktop_file"
chmod 644 "$desktop_file"
chown -R $USER:$GROUP "$install_dir"

chmod +x "$desktop_file"
chmod +x "$launch_path"

##############################
### COMPLETE DESKTOP SETUP ###
##############################

echo "updating desktop database..."
update-desktop-database ~/.local/share/applications/

echo
echo "thank you for installing the Bruunhilde-GUI!"
echo "...to uninstall again use uninstall-local.sh"
echo
