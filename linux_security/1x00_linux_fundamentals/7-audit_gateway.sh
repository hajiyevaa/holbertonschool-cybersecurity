#!/bin/bash
echo "#!/bin/bash" | sudo tee /usr/local/bin/audit-read-secret
echo "cat /var/www/html/secret_config.php" | sudo tee -a /usr/local/bin/audit-read-secret
chmod u+x /usr/local/bin/audit-read-secret
echo "$1 ALL=(root) NOPASSWD: /usr/local/bin/audit-read-secret" | sudo tee /etc/sudoers.d/audit-read-secret 
chmod 440 /etc/sudoers.d/audit-read-secret
