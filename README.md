# Catapult Keep Away

A 2D top-down arcade shooter focused on active resource management, built with the Godot Engine for HTML5/WebAssembly desktop browsers.

---

## Overview

In *Catapult Keep Away*, you command a horizontally moving catapult defending your base from advancing waves of enemy ships. Firing costs ammunition, and the only way to restock is to switch to your fishing rod and salvage sunken enemy wreckage from the water before your base is breached three times.

### Key Features
* **Dynamic Wave Scaling:** Enemy spawn rates, durability, and movement patterns escalate over time for high-score chasing.
* **60 FPS Web Export:** Built on Godot's mobile/compatibility rendering pipeline with custom 2D pixel art and retro audio cues for smooth browser playback.

---

## Controls

*Note: Designed for desktop physical or virtual keyboards (touchscreen input is not supported).*

| Action | Input |
| :--- | :--- |
| **Move Catapult (Left / Right)** | `A` / `D` or `Left` / `Right` Arrow Keys |
| **Pause / Resume** | `Esc` / `P` |

---

## Getting Started & Building from Source

### Prerequisites
* **Godot Engine** (with Mobile/Compatibility renderer support and HTML5/WebAssembly Export Templates installed)
* A modern desktop web browser (Chrome, Firefox, Safari, or Edge)

### Running Locally
1. Clone this repository:
   ```bash
   git clone https://github.com/<your-username>/catapult-keep-away.git
   cd catapult-keep-away
   ```
2. Open the **Godot Engine Project Manager**, click **Import**, and select the `project.godot` file in the root directory.
3. Press **F5** (or click **Run Project**) in the Godot editor to play locally.

### Exporting for Web (HTML5 / WASM)
1. In the Godot editor, navigate to **Project > Export**.
2. Select the **Web** preset (configured for single-threaded HTML5/WASM export).
3. Click **Export Project** to generate the `.html`, `.js`, `.wasm`, and `.pck` build artifacts.
4. Serve the exported directory with any local HTTP server (e.g., `python -m http.server`) and open it in a desktop browser.

---

## Architecture & Project Structure

The project follows Godot's hierarchical scene-tree architecture:

* `Game Manager`: Tracks global score, base health (3 breaches), pause state, and Game Over transitions.
* `Player`: Handles X-axis movement and toggles input.
* `Enemy Manager`: Controls time/score-based wave spawning, grid movement, and projectile/base collision checks.

---

## Documentation

Full software engineering documentation for this project is included in the repository:
* Software Project Final Report
