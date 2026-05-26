#!/bin/bash

clear
echo "============================================"
echo "      Auto Hacker Recon - OSINT Tool"
echo "============================================"
echo "    🧠 Recon like a ghost. Observe. Vanish."
echo ""

read -p "Enter a domain (example: google.com): " domain

# Clean domain name for filename use
clean_domain=$(echo "$domain" | sed 's/^www\.//' | cut -d. -f1)

# Generate unique filename: facebook.txt, facebook(1).txt, etc.
filename="${clean_domain}.txt"
counter=1
while [ -e "$filename" ]; do
    filename="${clean_domain}(${counter}).txt"
    ((counter++))
done

# Write the initial info to file
echo "Recon Report for $domain" > "$filename"
echo "Generated at: $(date)" >> "$filename"
echo "----------------------------------------" >> "$filename"

# Resolve IP
echo -e "\n[+] Resolving IP address for $domain..." | tee -a "$filename"
ip=$(dig +short "$domain" | tail -n 1)

if [ -z "$ip" ]; then
  echo "[!] Failed to resolve domain. Exiting." | tee -a "$filename"
  exit 1
fi

echo "$ip" | tee -a "$filename"

# WHOIS
echo -e "\n[+] Performing WHOIS lookup..." | tee -a "$filename"
whois "$domain" | tee -a "$filename"

# DNS Records
echo -e "\n[+] Fetching DNS records..." | tee -a "$filename"
dig ns "$domain" +short | tee -a "$filename"

# Nmap Scan
echo -e "\n[+] Running quick port scan..." | tee -a "$filename"
nmap -Pn -T4 --top-ports 10 "$domain" | tee -a "$filename"

# Done
echo -e "\n✅ Recon complete. Report saved as: $filename"

