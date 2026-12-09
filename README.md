# Cloud Pass — Interactive Mountain Motorcycle Game

**Live Demo:** **[hestayn.github.io/cloud-pass](https://hestayn.github.io/cloud-pass/)**

![Cloud Pass Game Preview](preview.jpg)

An interactive WebGL / Three.js mountain-pass motorcycle driving game built directly on top of the procedural world, volumetric cloud shaders, and lighting pipeline of **[Cloud Pass](https://threeui.com/cloud-pass)** by **[Meng To](https://github.com/MengTo)** (**[ThreeUI](https://threeui.com)**).

> **Attribution & Credits**
> The entire 3D procedural architecture (citadel, double-eaved palace roofs, stone curtain walls, karst ridges, terraced mountain villages, foliage), 48-layer volumetric cloud raymarching, atmospheric scattering, rigged rider/motorcycle setup (*Lin* & *Red Heron*), and synthesized score were originally authored by **[Meng To](https://github.com/MengTo)** for **[ThreeUI — Cloud Pass](https://threeui.com/cloud-pass)** under the MIT License.
>
> This repository adapts the passive cinematic scene into a **playable motorcycle game** with sweeping S-curve mountain roads, player-controlled riding physics, gravel powerslides, a live Aster-Glass HUD, and WebGL shader optimizations for high-refresh-rate displays.

---

## Gameplay Features

- **Playable Motorcycle Physics:** Throttle, front/rear disc braking with fork dive & stop-lamp glow, speed-dependent corner lean angles, 6-speed gearbox simulation, and off-road turf drag.
- **Winding Mountain Pass:** Multi-harmonic S-curves and mountain bends across a continuous road corridor with 240 Hz spring-damper suspension over 3D slate roadstones.
- **Gravel Drift Mechanics:** Kick out the rear wheel with `Space` to carve persistent tyre marks into the slate, kick up sunlit volumetric dust billows, fling 3D gravel chips, and strike flint sparks.
- **Live 3D & Glass HUD:** Updates both the 3D handlebar speedometer/tachometer needle on the motorcycle and the frosted-glass HUD (`KM/H`, gear, RPM bar, distance, active GPU & FPS).
- **Dynamic Sky & Camera:** 5 lighting presets (*Sunrise*, *Daylight*, *Sunset*, *Storm with lightning & thunder*, *Night with paper lanterns & fireflies*), 3 chase camera presets, mouse orbit, and scroll-wheel wide-angle lens distortion.
- **High-FPS Shader Optimizations:** Half-resolution bilinear volumetric cloud pass, jittered 5-tap motion blur / DoF, throttled reflection probe updates, and selectable quality modes (*Performans*, *Yüksek*, *Ultra 1080p*).

---

## Controls

| Input | Action |
|---|---|
| `W` / `↑` | Throttle (Gas) |
| `Shift` + `W` | Aero Tuck / Turbo (up to ~155 km/h) |
| `S` / `↓` | Front & Rear Brakes (hold at standstill to back up) |
| `A` `D` / `←` `→` | Steer & Lean into Corners |
| `Space` | Rear Brake / Gravel Drift |
| `C` | Cycle Chase Camera (*Standard*, *Close Action*, *Panoramic*) |
| `G` | Cycle Graphics Preset (*Performans*, *Yüksek*, *Ultra 1080p*) |
| `L` | Cycle Sky & Time of Day (*Sunrise*, *Daylight*, *Sunset*, *Storm*, *Night*) |
| `M` | Toggle Dynamic V-Twin Engine Audio & Synth Score |
| `R` | Reset Bike to Road Center |
| Mouse Drag / Wheel | Orbit Camera / Wide-Angle Fisheye Lens (Double-click to reset) |

---

## Running Locally

Serve the directory with any static HTTP server:

```bash
python3 -m http.server 8420
```

Then open `http://127.0.0.1:8420` in a WebGL2-capable browser.

On **Ubuntu / Linux laptops with NVIDIA Optimus (`on-demand` PRIME)**, use the included launcher to run Microsoft Edge on the discrete NVIDIA GPU via EGL without VSync lock:

```bash
./baslat.sh
```

---

## License & Third-Party Credits

Released under the [MIT License](LICENSE).

- **Original Scene & Shaders:** [Cloud Pass](https://threeui.com/cloud-pass) — Copyright (c) 2026 [Meng To](https://threeui.com) (MIT)
- **3D Engine:** [Three.js r149](https://threejs.org/) (MIT) & [fflate](https://github.com/101arrowz/fflate) by Arjun Barrett (MIT)
- **Materials:** [Poly Haven](https://polyhaven.com/) CC0 (*Medieval Blocks 03*, *Rusty Metal Sheet*, *Rocky Gravel*, *Rock Face 03*)
- **Models:** *Red Heron* & *Lin* meshes generated with [Tripo3D](https://www.tripo3d.ai/), rigged by ThreeUI / Heron Post
- **Typography & Icons:** [Geist](https://github.com/vercel/geist-font) (SIL OFL 1.1) & [Solar Linear Icons](https://icon-sets.iconify.design/solar/) by 480 Design (CC BY 4.0)
