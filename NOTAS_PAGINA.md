# Notes for the Horror Lights & Shadows Nexus page

(Facts to go into the page text, in Portuguese and English.)

## Shadows: 8 lights (default)

- Characters (monsters, humans, your own body) and objects (crates, machines, weapons on the floor) cast real-time
  shadows.
- They are cast from the 8 strongest lights near you, within 40 ft (`MaxLights=8`, `Range=40` in `SS2Shadows.ini`).
- Walls, floors and ceilings receive shadows but do not cast them: their shadows are already baked into the map's
  original lighting.
- The head lamp (T) casts shadows from your head, only inside its beam. While it is on, it takes one of the 8 shadow
  lights (`LampShadow`, `LampCone`).

## Performance (measured 2026-12-11)

How it was measured:
- Hardware and resolution: RTX 4070 Ti, Ryzen 7 7800X3D, 2560x1440, the game capped at 60 fps.
- GPU clock locked at 1500 MHz, so every run uses the same clock.
- GPU busy time per frame from nvidia-smi; shadow passes timed with GPU timestamps (`PerfLog=1`).
- Room: Med/Sci, 8 lights nearby, about 55 characters and objects in range.

| Setting                          | GPU time per frame | of which shadow maps | of which applying the shadows |
|----------------------------------|--------------------|----------------------|-------------------------------|
| Mod off (`Enabled=0`)            | 3.1 ms             | -                    | -                             |
| 4 lights                         | 7.6 ms             | 1.5 ms               | 1.2 ms                        |
| 8 lights                         | 9.3 ms             | 2.3 ms               | 2.1 ms                        |
| 8 lights, head lamp on           | 9.3 ms             | 2.4 ms               | 1.9 ms                        |

The rest of the difference to "off" is the darkness pass and the depth copies.

**Other rooms:** a room with only 4 lights nearby (Recreation 1) costs the same with `MaxLights=4` or `8`: 6.6 ms.

**Normal clocks:** at the 4070 Ti's usual clock (about 2.6 GHz), all figures are about 40% lower. 8 lights there are
about 5.4 ms per frame, of a 16.7 ms frame at 60 fps.

**What drives the cost:**
- **Lights:** each shadow light redraws every nearby character and object 6 times, once per cube face. Going from 4
  to 8 lights adds about 25% to the mod's GPU work in a room that has 8 lights.
- **Objects:** cost grows with the number of characters and objects near you. A crowded room can cost about 1.5x
  the figures above.
- **Resolution:** applying the shadows scales with the screen's pixels. 1080p needs about 55% of the 1440p work for
  that part.
- **Video memory:** shadow maps take 1024 x 1024 x 4 bytes x 6 faces x 8 lights = 192 MB (96 MB with 4 lights). With
  `MapSize=2048` that is 4x.
- **CPU:** small. The extra work is on the graphics card.

## Hardware for 8 lights (estimate)

Estimated by scaling the measurement above by the relative speed of each card. Not tested on those cards. The
estimate keeps a margin for crowded rooms.

| | Graphics card | Video memory | Resolution / fps |
|---|---|---|---|
| Minimum | GTX 1660 Super, RTX 2060, RX 5600 XT | 4 GB | 1080p, 60 fps |
| Recommended | RTX 3060, RX 6600 XT or better | 6 GB | 1440p, 60 fps |

- **Both tiers:** Direct3D 11 (feature level 11.0), any 4-core CPU, 8 GB RAM.
- **Weaker cards** (GTX 1060, GTX 1650, RX 580): use `MaxLights=4`. If that is still slow, also use `MapSize=512`.
  `Enabled=0` turns the shadows and the darkness off entirely.

## Settings window (L)

- **Opening:** L opens an in-game window, drawn by the d3d11.dll. The mouse moves its own pointer, and no clicks
  reach the game while it is open.
- **Controls:**
  - sliders with − / + buttons and switches for every light and shadow setting (lights 1-8, range, strength, edge
    softness, shadow length, objects casting, darkness, lamp glow and reach, glow kept, head lamp shadow and cone,
    map resolution);
  - "Defaults" and "Close and save" buttons.
- **When changes apply:** at once, except the map resolution, which applies on the next start. Closing saves to
  `SS2Shadows.ini`.
- **Settings:** `PanelKey` (virtual-key code) changes the key. `Active` is the window's on/off switch. `Enabled=0`
  still turns the dll off entirely.
