

#!/bin/bash

echo "PASSWORD GENERATOR"
echo "Enter password length:"
read length

if ! [[ "$length" =~ ^[0-9]+$ ]] || [ "$length" -lt 8 ]; then
    echo "Please enter a number greater than or equal to 8"
    exit 1
fi

password=$(tr -dc 'A-Za-z0-9!@#$%^&*()_+' < /dev/urandom | head -c "$length")

echo "Generated Password: $password"
