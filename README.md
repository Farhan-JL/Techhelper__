# Techhelper__
Tech Helper is a collaborative platform where developers solve programming issues, share expertise, and earn points for helpful answers. It connects users through topic-based queries, email notifications, job and internship opportunities, and administrative support, creating a community that encourages learning and professional growth.
User Manual (How to Install and Use the System):
1. Required Software
● Python
● XAMPP
● MySQL/MariaDB database service and PHP.
2. Start MySQL and Import the Database
● Open the XAMPP Control Panel and start MySQL.
● Visit http://localhost/phpmyadmin in a browser.
● Create a database named techhelper.
● Select the techhelper database, open the “Import” tab, choose the project's techhelper.sql
file, and click “Import”
3. Configure Environment Variables
● Open the project's .env file (or create it from .env.example if the project provides one).
● Set the database name, username, password, host, and port to match the MySQL
installation. The usual local settings are database name techhelper, host 127.0.0.1, port
3306, and username root.
● Add a valid Gemini API key to the AI service's environment file, following the variable
name shown in the project's provided config.
● Set the AI service shared secret in both the Django and AI-service config so the values
match.
4. Install Python Dependencies
● Open Command Prompt in the main project folder (the folder containing manage.py).
➢ python -m venv env
➢ env\Scripts\activate
➢ pip install -r requirements.txt
➢ If Pillow is not installed, then run: pip install Pillow
5. Apply Database Migrations
● python manage.py migrate
6. Start the AI Service
● Open a second Command Prompt in the main project folder.
➢ Start the PHP AI service with the project's service entry point. For the supplied
project layout,
use: php -S 127.0.0.1:8001 -t ai_service/public ai_service/public/index.php
● Keep this terminal open. If the project folder uses a different AI-service entry point, use
the command documented in its README or config.
7. Start Django and Open the Website
● Return to the first Command Prompt, where the env virtual environment is activated.
➢ python manage.py runserver
● Open a browser and visit:
➢ http://127.0.0.1:8000/
Important
● Keep XAMPP MySQL, the PHP AI service, and the Django development server running
while using TechHelper.
● The .env settings and API key must be configured on each new computer
