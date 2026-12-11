# BTRImgDownloader 

Honestly i didn't know and didn't find exact reason why i built this, lmao.

A simple, lightweight Windows GUI tool built with PowerShell to bulk-download *Bocchi the Rock!* images directly from Pinterest using `gallery-dl`.

## ✨ Features
- **One-Click Launcher:** Just double-click `Run_BTRImgDownloader.bat`—no terminal commands or execution policy setup needed.
- **Beginner-Friendly GUI:** Clean and simple interface designed for anyone to use.
- **Auto-Setup:** Automatically checks and installs **Python** & **gallery-dl** in one click if they aren't installed on your PC.
- **Custom Save Location:** Choose any folder on your drive (`C:\`, `D:\`, etc.), and it will automatically organize images into character subfolders (`Hitori Gotoh`, `Ikuyo Kita`, `Nijika Ijichi`, `Ryo Yamada`).
- More characters will be added soon.

## 🖥️ Requirements
- **An internet connection**
- **Python. The app offer options to install it if you didnt have it yet but you can get them [here.](https://www.python.org/downloads/)**
- **gallery-dl.** To install via app just click ```Install Python & gallery-dl``` or:
```bash
python -m pip install -U gallery-dl
```

## 🚀 How to Use
1. Download the repository as a ZIP (`Code` -> `Download ZIP`) and extract it, or download both `BTRImgDownloader.ps1` and `Run_BTRImgDownloader.bat` into the **same folder**.
2. Double-click **`Run_BTRImgDownloader.bat`** to launch the app.
3. If the character buttons are disabled, click **Install Python & gallery-dl** and wait for the setup to finish.
4. Select your preferred **Save Location** (or click **Browse...**).
5. Click any character button to start bulk downloading.
6. Press `Ctrl + C` inside the PowerShell download window anytime to stop/cancel the process.

## ⚠️ Disclaimer
- **Unofficial Fan Tool:** This project is made by a fan and is not affiliated with, endorsed, or sponsored by Aki Hamazi, Houbunsha, Aniplex, or CloverWorks.
- **No Hosting / Client-Side Only:** This tool does **not** host, store, or distribute any copyrighted media. It simply automates `gallery-dl` locally on your machine to fetch publicly accessible links from Pinterest.
- **Personal Use Only:** All downloaded content belongs to its respective copyright holders and artists. Please use downloaded images strictly for personal, non-commercial purposes.

## 👤 Credits
- Found a bug or the app suddenly not working? Tell me by opening an **issue!**
- Created by **raffa3527** ([Website](https://ashyraffa32.github.io))
- Powered by [gallery-dl](https://github.com/mikf/gallery-dl)
