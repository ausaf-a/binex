#!/bin/sh

HERE=$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )
ROOT=$HERE/../

# TODO: Shift back to this or keep existing method?
# This handled api key which is not required and checked kflag
# $ROOT/bin/init

sudo $ROOT/bin/setup disable_aslr

sudo dpkg --add-architecture i386
sudo apt-get update
sudo apt-get install -y libseccomp-dev libseccomp-dev:i386

# add incommon.crt
if [ ! -e /usr/share/ca-certificates/extra/incommon.crt ]; then
  wget https://www.incommon.org/certificates/repository/sha384%20Intermediate%20cert.txt -O /home/vagrant/incommon.pem
  sed -i 's/\r/\n/g' /home/vagrant/incommon.pem
  openssl x509 -in /home/vagrant/incommon.pem -inform PEM -out /home/vagrant/incommon.crt
  sudo mkdir -p /usr/share/ca-certificates/extra
  sudo mv /home/vagrant/incommon.crt /usr/share/ca-certificates/extra/incommon.crt
  sudo bash -c 'echo -ne "extra/incommon.crt\n" >> /etc/ca-certificates.conf'
  sudo update-ca-certificates
fi

cat <<EOF
 _          _    ____
| |    __ _| |__|___ \
| |   / _\` | '_ \ __) |
| |__| (_| | |_) / __/
|_____\__,_|_.__/_____|
                    cs6265
EOF
