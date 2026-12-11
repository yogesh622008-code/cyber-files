
#!/bin/bash

echo "1. Create New User"
echo "2. Delete User"
echo "3. List All Users"

echo "Enter your choice:"
read ch

case $ch in
1)
    echo "Enter username:"
    read name
    sudo useradd "$name"
    echo "User created successfully"
    ;;
2)
    echo "Enter username:"
    read name
    sudo userdel "$name"
    echo "User deleted successfully"
    ;;
3)
    cut -d: -f1 /etc/passwd
    ;;
*)
    echo "Invalid choice"
    ;;
esac
