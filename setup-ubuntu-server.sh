#! /bin/bash
# Programming and idea by : Iman Homayouni
# GitLab : http://gitlab.homayouni.info/
# Email : iman@homayouni.info
# Last update : Sat, 27 Dec 2025 16:46:56
# necessary-packages v2
# ------------------------------------------------------------------ #

# check os version
grep -i ubuntu /etc/os-release &> /dev/null
if [ "$?" != "0" ] ; then
    # print msg on terminal
    echo -e "[>] Error: Just use this script on Gnu/Linux Ubuntu"

    # exit from program
    exit 1
fi

# update package headers
apt-get update

# run dist upgrade
apt-get dist-upgrade -y

# remove unnecessary packages
apt-get autoremove -y

# install some packages
apt-get install -y tmux \
    net-tools \
    dnsutils \
    htop \
    iotop \
    openssh-server \
    vim \
    bmon \
    nload \
    ethstatus \
    p7zip-full \
    zip \
    unzip \
    build-essential \
    libssl-dev \
    aria2 \
    gcc \
    wget \
    curl

# remove apt cache files
apt-get clean