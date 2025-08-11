# 🛡️ Threat Radar Simulator (QML)

This project is a simple radar simulation built using **QtQuick**, **QtQuick.Controls**, and **QtQuick.Shapes**.  
Users can click on the radar area to simulate either **"threats"** (red points) or **"safe zones"** (green points).  
Hostile targets are automatically linked with a directional line pointing to a central safe location.

---

## 🧩 Features

- 🎯 Clicking on the radar area adds a point (70% chance it will be hostile).
- 🟥 Hostile points are red and show a line pointing toward the safe zone.
- 🟩 Safe points are green and do not have direction lines.
- 💡 Radar sweep animation (rotating translucent arc).
- 🟢 Central safe zone highlighted with a pulsing animation.
- 🔄 `Reset` button clears all targets on the radar.

---

## 🖼️ Interface Overview

- **Radar:** A dark-themed square with a glowing green border.
- **Points:** Red (hostile) or green (safe) circular markers.
- **Safe Zone:** A small lime-green circle near the top center.
- **Reset Button:** Yellow with black text, placed below the radar.

---

## 📁 Files

- `main.ui.qml` – Main user interface (QML).
- `README.md` – Project description and instructions.

---

## ▶️ How to Run

> 📌 Requirements: Qt Design Studio or Qt Creator with QML support.

1. Open `main.ui.qml` in Qt Design Studio or Qt Creator.
2. Click **Run** or **Preview** to start the UI.
3. Click inside the radar area to generate points.
4. Use the `Reset` button to clear all points.

---

## 💡 Ideas for Improvement

- Display counters for safe and hostile zones.
- Add sound effects or warning alerts for threats.
- Simulate moving targets.
- Auto-remove old targets after a certain time.

---

## 🛠️ Technologies Used

- Qt 6+
- QML: Qt Quick, Controls, Shapes
- Canvas API for drawing direction lines

---

## 📸 Screenshot

![Radar UI Screenshot](screenshots/radar_ui_example.png)

---

Made with 💚 using QML
