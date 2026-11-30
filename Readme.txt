===============================================================
Tech Helper — Developer Community & Problem-Solving Platform
===============================================================

Tech Helper is a web-based community platform where developers can easily find solutions to their technical errors, post questions with source code, and help fellow developers while earning reputation points.

---------------------------------------------------------------
1. DATABASE MIGRATION TO SQLITE (Completed)
---------------------------------------------------------------
- Migrated default database from MySQL to SQLite (`db.sqlite3`).
- Fully imported all records from `techhelper.sql`:
  * Developer user accounts (`app_users`)
  * Technical questions & code snippets (`users_questions`)
  * Community comments & solutions (`questions_comments`)
  * Profile tokens, jobs, internships, and payment requests
- Configured media file serving for profile pictures and uploads in `H:\Rupoma\TechHelper\uploads/`.

---------------------------------------------------------------
2. COMPLETE MODERN UI REDESIGN (Completed)
---------------------------------------------------------------
- Brand new modern responsive design built with Bootstrap 5.3, Bootstrap Icons, Google Fonts (Plus Jakarta Sans & JetBrains Mono), and Prism.js syntax highlighting.
- Modular base template (`templates/base.html`) eliminating redundant code across all pages.
- Modern developer theme (`static/css/techhelper_modern.css`):
  * Clean cards, smooth elevation, glassmorphism navbar.
  * Technology category badges with distinct color palettes (Django, Flutter, Python, Java, C Programming, HTML).
  * Syntax-highlighted code containers with one-click "Copy Code" button.
  * Developer reputation points badge pill with gold star indicator.
  * Mobile-responsive layout and interactive alerts.

---------------------------------------------------------------
3. DEMO ACCOUNTS FOR TESTING
---------------------------------------------------------------
1. Account 1:
   Name:     Tasnia tasnim Rupoma
   Email:    demo1@gmail.com
   Password: 123456
   Expert:   Django (200 Pts)

2. Account 2:
   Name:     ALx
   Email:    demo2@gmail.com
   Password: 123456
   Expert:   Flutter (150 Pts)

3. Account 3:
   Name:     Bob
   Email:    demo3@gmail.com
   Password: 123456
   Expert:   Python (100 Pts)

* You can also register any new account via the Sign Up page (100 starter points).

---------------------------------------------------------------
4. HOW TO RUN ON ANY LAPTOP / PC
---------------------------------------------------------------
This project is configured with a portable Virtual Environment (`env`) and `requirements.txt`.

1. Just double-click `run.bat`!
   - It will automatically detect Python.
   - It will use the virtual environment (`env`) or automatically build it if moved to a new machine.
   - It will start the server at http://127.0.0.1:8000/ and open your browser automatically.

2. If running manually from terminal:
   cd H:\Rupoma\TechHelper
   .\env\Scripts\python.exe manage.py runserver 127.0.0.1:8000
===============================================================
