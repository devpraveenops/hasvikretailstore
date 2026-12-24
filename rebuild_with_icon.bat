python -m PyInstaller --noconfirm --onefile --windowed `
  --collect-all customtkinter `
  --icon ".\assets\app.ico" `
  --add-data "assets\app.ico;assets" `
  --add-data "assets\app.png;assets" `
  --name RetailManagerPro --paths . run_app.py
