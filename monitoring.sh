#/bin/bash

#Acrchitecture info
aInfo=$(uname -a)

#General info of system
CPU=$(lscpu | grep -i "Socket(s)" | awk '{print $2}')
vCPU=$(lscpu |grep -i "CPU(s):" | head -n 1 | awk '{print $2}')
aRAM=$(free -m | grep Mem | awk '{print $2}')
uRAM=$(free -m | grep Mem | awk '{print $3}') 
uDisk=$(df -m  | grep /dev | head -n 1 | awk '{print $3}')
aDisk=$(df -h  | grep /dev | head -n 1 | awk '{print $2}')
UDisk=$(df | grep /dev | head -n 1 | awk '{print $5}')
uCPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8 "%"}')
lBoot=$(who -b | awk '{print $3,$4}')
sLVM=$(vgs --noheadings &>/dev/null && echo "yes" || echo "no")
cTCP=$(netstat -tlpua | grep ESTABLISHED | wc -l)
cUser=$(whoami)

#Network information
int="wlp2s0"
ipAddr=$(ip -4 addr show ${int} | awk '/inet/ {print $2}' | cut -d/ -f1)
ipMac=$(ip link show ${int} | awk '/ether/ {print $2}')

#Sudo logs
sPath="/var/log/sudo.log"
sCount=$(sudo grep 'COMMAND' ${sPath} | wc -l)

echo "#Architecture: ${aInfo} "
echo "#CPU Physsical: ${CPU}" 
echo "#vCPU: ${vCPU}"
echo "#Memory Usage: ${uRAM}/${aRAM}MB ($((${aRAM}/${uRAM}))%)" 
echo "#Disk Usage: ${uDisk}/${aDisk} (${UDisk})" 
echo "#CPU load: ${uCPU}"
echo "#Last boot: ${lBoot}"
echo "#LVM use: ${sLVM}"
echo "#Connections TCP: ${cTCP} ESTABLISHED"
echo "#User log: ${cUser}" 
echo "#Network: ${ipAddr} ${ipMac}"
echo "#Sudo: ${sCount}" 
