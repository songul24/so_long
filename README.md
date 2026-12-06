# so_long

A small 2D game written in C with **MiniLibX**. You play a butterfly: collect all the flowers, avoid the spiders, then reach the exit. Maps are loaded from `.ber` files and validated before the game starts.

<p align="center">
  <img src="textures/image.png" width="500" />
</p>

## Gameplay

- Move with the **arrow keys**, and quit with **ESC**
- Collect every flower (`C`) to unlock the exit (`E`)
- Touching a spider (`M`) means game over
- The move counter increases with each step
- Animated sprites for the butterfly, flowers and spiders

## Map format

A `.ber` file made of these characters:

| Char | Meaning |
|------|---------|
| `1` | Wall |
| `0` | Empty space |
| `P` | Player start |
| `E` | Exit |
| `C` | Collectible |
| `M` | Enemy |

The map must be rectangular, surrounded by walls, contain one `P` and one `E`, at least one `C`, and have a valid path to every collectible and the exit.

## Build & Run

```bash
git clone https://github.com/songul24/so_long.git
cd so_long

# 1. Clone MiniLibX in the root and build it
git clone https://github.com/42Paris/minilibx-linux.git
make -C minilibx-linux

# 2. Build the game
make

# 3. Play
./so_long maps/map1.ber
```

Requires `cc`, `make`, X11 and Xext (`sudo apt install libx11-dev libxext-dev`).

## Author

Made by [machaouk](https://github.com/songul24) as part of the 42 curriculum.
