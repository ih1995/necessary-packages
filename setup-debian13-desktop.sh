#! /bin/bash
# Programming and idea by : Iman Homayouni
# GitLab : http://gitlab.homayouni.info/
# Email : iman@homayouni.info
# Last update : Sat, 27 Dec 2025 16:46:56
# necessary-packages v2
# ------------------------------------------------------------------------------------------------------------------ #

# static variables
install_chrome='yes'
install_drawio='yes'
install_vn='yes'
install_vmware_workstation='yes'
install_vimrc='yes'

# static variable
vw_link='https://fdn.digiboy.ir/dlir-s3/VMware-Workstation-Full-17.5.2-23775571.x86_64.bundle'
gc_link='https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb'
dio_link='https://github.com/jgraph/drawio-desktop/releases/download/v29.0.3/drawio-amd64-29.0.3.deb'
vn_link='https://github.com/2dust/v2rayN/releases/download/7.16.8/v2rayN-linux-64.deb'
vimrc_link='https://github.com/tbhaskar78/vimrc'
# ------------------------------------------------------------------------------------------------------------------ #

# print header on terminal
echo -e "[>] ------------------------------------------------------------------------------------------ [<]"
echo -e "[>] Just use on Gnu/Linux Debian 13.2 (trixie)"
echo -e "[>] This script install : "
echo -e "[>]     VMware-Workstation-Full-17.5.2 | From digiboy website"
echo -e "[>]     google-chrome latest version   | From google servers"
echo -e "[>]     drawio version 29.0.3          | From github"
echo -e "[>]     v2rayN 7.16.8 version          | From github"
echo -e "[>]     special vimrc                  | From github (https://github.com/tbhaskar78/vimrc)"
echo -e "[>] ------------------------------------------------------------------------------------------ [<]"
echo -e  "[>] You can edit some variables from source code"
echo -en "[>] Press enter to continue " ; read q

# check os version
grep trixie /etc/os-release &> /dev/null
if [ "$?" != "0" ] ; then
    # print msg on terminal
    echo -e "[>] Error: Just use this script on Gnu/Linux Debian 13.2 (trixie)"

    # exit from program
    exit 1
fi

# remove old temp dir
rm -rf /tmp/setup-debian13-desktop &> /dev/null

# create temp dir
mkdir /tmp/setup-debian13-desktop

# move to temp dir
cd /tmp/setup-debian13-desktop

# update packages header
apt-get update

# upgrade system
apt-get dist-upgrade -y

# remove old packages
apt-get autoremove -y

# delete old deb files
apt-get clean

# install some packages
apt-get install -y git \
    vim \
    net-tools \
    vlc \
    ethstatus \
    curl \
    wget \
    aria2 \
    htop \
    iotop \
    tmux \
    keepassx \
    p7zip-full \
    gparted \
    konqueror \
    kolourpaint \
    dnsutils \
    rdate \
    rdesktop \
    build-essential \
    gcc \
    wireshark \
    remmina \
    xsensors \
    cpupower-gui

# install kernel headers package
apt-get install -y linux-headers-$(uname -r)

# google chrome installation section
if [ "$install_chrome" = "yes" ] ; then

    # download google chrome
    aria2c -x 12 "$gc_link"

    # install google chrome
    apt install -y ./google-chrome-stable_current_amd64.deb
fi

# drawio installation section
if [ "$install_drawio" = "yes" ] ; then

    # download drawio
    aria2c -x 12 "$dio_link"

    # install drawio
    apt install -y ./drawio-amd64-29.0.3.deb
fi

# v2rayN installation section
if [ "$install_vn" = "yes" ] ; then

    # download v2rayN
    aria2c -x 12 "$vn_link"

    # install v2rayN
    apt install ./v2rayN-linux-64.deb
fi

# VMware Workstation installation section
if [ "$install_vmware_workstation" = "yes" ] ; then

    # download VMware Workstation
    aria2c -x 12 "$vw_link"

    # change bundle file perm
    chmod +x VMware-Workstation-Full-17.5.2-23775571.x86_64.bundle

    # run and install bundle file
    ./VMware-Workstation-Full-17.5.2-23775571.x86_64.bundle

    # download vm-host-modules project from github 
    git clone https://github.com/bytium/vm-host-modules.git

    # change dir to project
    cd vm-host-modules

    # change branch
    git checkout 17.5.2

    # compile vmmon and vmnet kernel module
    make ; make install

    # load vmmon and vmnet kernel module on system
    modprobe -v vmmon
    modprobe -v vmnet

    # back to orig dir
    cd ..
fi

# vimrc installation section
if [ "$install_vimrc" = "yes" ] ; then

    # get project
    git clone https://github.com/tbhaskar78/vimrc

    # install special vimrc for root
    cp vimrc/vimrc /root/.vimrc

    # install special vimrc for all users
    for user in $(ls -1 /home/) ; do
        cp vimrc/vimrc /home/$user/.vimrc
    done
fi

# remove old dir
rm -rf /tmp/setup-debian13-desktop &> /dev/null
