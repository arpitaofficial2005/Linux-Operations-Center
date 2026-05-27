#!/bin/bash
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'
while true
do
clear
echo -e  "${GREEN}==== Linux Operations Center====${NC}"
echo "1. check CPU usage"
echo "2. check RAM usage"
echo "3. Disk Health"
echo "4. Network status"
echo "5. Backup Files"
echo "6. Generate Report"
echo "7. EXIT"

read -p "enter choice:" choice
case $choice in 
1)
echo -e "${RED}=====CPU usage====${NC}"
top -bn1 | head -10;;
2)
echo -e "${RED}====RAM usage====${NC}"
free -h;;
3)
echo -e "${RED}====Disk health====${NC}"
df -h;;
4)
echo -e "${RED}=====Network status====${NC}"
echo "Your IP  Address:"
hostname -I
echo ""
echo "Internet Test :"
ping -c 4 google.com
;;
5)
echo -e "${RED}=====Backup fileS====${NC}"
mkdir -p backup
cp operations.sh backup/
echo "Backup created successfully"
;;
6)
echo -e "${RED}====Generated Reports====${NC}"
{
echo "===System reports==="
date
echo ""
echo "CPU"
Top -bn1 | head -5
echo ""
echo "RAM"
free -h
} > report.txt
echo " Report saved as report.txt"
;;
7)
exit
;;
*)
echo "Invalid"
;;
esac
read -p "Press Enter"

done

