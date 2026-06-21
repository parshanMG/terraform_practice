#!/bin/bash

# Install NGINX
apt update -y
apt install nginx -y

# Start NGINX service
systemctl enable nginx
systemctl start nginx

# Portfolio HTML
cat <<EOF > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Parshan Giahi | Portfolio</title>
  <style>
    body {
      font-family: Arial, sans-serif;
      background-color: #f4f4f4;
      text-align: center;
      padding: 50px;
    }
    h1 { color: #333; }
    p  { font-size: 18px; color: #666; }
    a  { color: #007BFF; text-decoration: none; }
  </style>
</head>
<body>
  <h1>Hi, I'm Parshan Giahi</h1>
  <p>DevOps · Cloud · Content Creator</p>
  <p>
    <a href="https://www.linkedin.com/in/parshangiahi/" target="_blank">LinkedIn</a>
  </p>
</body>
</html>
EOF