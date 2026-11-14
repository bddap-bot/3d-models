# Beard clip

A clip that holds in a full beard by the hair alone and carries a replaceable chew for a small parrot riding on the shoulder. The bird chews the refill; the plastic is only the frame.

| worn | part (`clip`) |
|---|---|
| ![worn](worn.png) | ![scale](scale.png) |

It is a bobby pin with a wave: two prongs 50 mm long, 7 mm thick, separated by a 0.7 mm slot that runs as a sine (0.8 mm amplitude, 8 mm pitch) from a 2.6 mm relief hole to a 2.4 mm lead-in at the tips. Slid along the jaw, the inner 4 mm prong goes under a lock of beard and the outer prong over it. The lock bends through the wave and the inner prong springs back on it. The hair runs straight through the slot, with nothing that hooks it, so a hard pull slides the clip off instead of pulling hairs.

The refill sits in a tapered tube on the outer prong. It hangs below the clip, toward the shoulder, with its mouth at the bottom. A refill is pushed in until it wedges; the taper is under 3° a side, so it locks by friction. The narrow end has a 1.2 mm floor with a 2.6 mm vent.

| part | bore, mouth → floor | refill | depth gripped, below the rim round |
|---|---|---|---|
| `clip` | 5.6 → 2.8 mm | cocktail straw, 3–5 mm | 35 mm at 3 mm, 21 mm at 4 mm, 7 mm at 5 mm |
| `clip_wide` | 9.0 → 5.6 mm | paper straw, sola or balsa stick, or a bundle of thin straws, 6–8.5 mm | 33 mm at 6 mm, 22 mm at 7 mm, 10 mm at 8 mm, 4.5 mm at 8.5 mm |

`refills` at the top of [beard-clip.scad](beard-clip.scad) names each part and its bore; add a row for another refill.

For the bird:
- The prongs are at least 3.4 mm across and 7 mm deep, the tube wall 2.8 mm. The top edges have a 1.2 mm round, the bottom a 0.6 mm chamfer.
- There are no teeth or other free tips for a beak to snap off.
- Below the edge rounds, every empty opening is under 3 mm (slot, lead-in, relief hole, vent) or is the refill bore, so no gap traps a toe. The rounds flare the slot and lead-in open at the faces into a V, not a pocket. `assert`s keep the widths.

Spring: both prongs are cantilevers, 4 × 7 mm inside and 5.5 × 7 mm outside. Opened 2 mm at the tips, they press about 4.5 N and strain the PLA about 0.35%, by calculation with E = 3.5 GPa. They bend in the plane of the layers.

It prints flat with the tube standing up, with no supports, bridges or overhangs past 45°.

[render.sh](render.sh) draws both pictures from `out/clip.stl`. The jaw and beard are a proxy, and the red tube is a 4 mm straw.
