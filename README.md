# Cockpit Desktop

Cockpit Desktop is a simple native desktop application for running
[Cockpit](https://cockpit-project.org/) as a standalone app, without requiring
an external web browser.

It is built using **Tauri** and the system WebView, making it lightweight and
well integrated with Linux desktops.

Tested on **openSUSE Tumbleweed**.

---

## Features

- Native desktop window for Cockpit
- No Chromium or external browser required
- Uses the system WebView
- Simple user-local installer and uninstaller
- Integrates with the desktop application menu

---

## Requirements

- Cockpit installed and enabled:
  ```bash
  sudo systemctl enable --now cockpit.socket
  ```
- Node.js and npm (for building)
- Rust toolchain (for Tauri)

---

## Build and Install

Clone the repository:

```bash
git clone https://github.com/5kr1k/cockpit-desktop.git
cd cockpit-desktop
```

Build the application:

```bash
npm install
npm run tauri build
```

Install locally (no root required):

```bash
./install.sh
```

After installation, you can launch **Cockpit Desktop** from your application menu.

---

## Uninstall

To remove the application completely:

```bash
./uninstall.sh
```

This will remove:
- the executable from `~/.local/bin`
- the desktop entry
- the application icon

---

## Status

This project is currently in early development.
Packaging formats such as **Flatpak** or **AppImage** are planned.

---

## Contributing

Ideas, testing, and suggestions are welcome.

---

## License

GPL-3.0-or-later
