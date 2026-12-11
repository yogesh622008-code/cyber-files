
#!/bin/bash

echo "----- VPN MENU -----"
echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"

echo "Enter your choice:"
read ch

case $ch in
1)
    sudo openvpn --config vpn.ovpn
    ;;
2)
    sudo pkill openvpn
    echo "VPN Disconnected"
    ;;
3)
    curl -s https://api.ipify.org
    echo
    ;;
*)
    echo "Invalid choice"
    ;;
esac
