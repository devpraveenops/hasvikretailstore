# RetailManagerPro Fixed Files

Copy these files into your project root (D:\Projects\Python_Desktop\retail_manager\), keeping your existing config.py, db.py, pdf_invoice.py, and ui/ folder inside retail_manager/.

- setup_and_run.bat: Creates .venv, installs requirements.txt, checks __init__.py casing, sets PYTHONPATH, and runs run_app.py.
- build_retail_manager.bat: Builds dist\RetailManagerPro.exe with RetailManagerPro.spec and refreshes the icon cache.
- RetailManagerPro.spec: Bundles customtkinter, assets/app.ico, and assets/app.png, and embeds assets/app.ico.
- run_app.py: Includes frozen (_MEIPASS) and dev sys.path guards.
- pyproject.toml: Fixes the script entry point to run_app:main.
- requirements.txt: Pins customtkinter, packaging, reportlab, and pyinstaller.
- retail_manager/__init__.py: Package exports.
- assets/app.ico & assets/app.png: Multi-size custom icon assets.
