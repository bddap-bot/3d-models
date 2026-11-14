# Ear chew holder

An over-ear holder for a bird chew. A hearing-aid-style hook sits over the top of an adult ear and down behind it; a short arm carries a socket below and behind the earlobe that grips a replaceable chew, so a small parrot riding on the shoulder chews the refill instead of skin. The plastic is only the frame.

![on a head proxy, from behind the ear](on-ear.png)

![the part, with a 50 mm scale bar](scaled.png)

## Refill

The socket is a 24 mm deep oval bore, open at the bottom and closed at the top. `refill = [lo, hi]` sizes it: the bore is `hi + 1.4` mm tall throughout and narrows from `hi - 0.2` mm wide at the mouth to `lo - 0.6` mm at the bottom, so any straw from `lo` to `hi` wedges at some depth and is squeezed flat against its own springback.

| `refill` | bore, mouth → bottom | for |
|---|---|---|
| `[3, 5]` (default) | 6.4 × 4.8 → 6.4 × 2.4 mm | one 3–5 mm cocktail straw, or two 3 mm straws stacked in the tall axis |
| `[6, 8]` | 9.4 × 7.8 → 9.4 × 5.4 mm | one 6–8 mm paper straw or a 6–8 mm sola or balsa stick |

Only friction holds the refill, so a hard tug pulls it out of the socket. The hook only rests over the ear and is open at the front.

## Shape

- `ear` scales the hook: at 1.0 its centreline radius is 13.5 mm (20 mm inside) and its back leg runs 32 mm down behind the ear; the part is 44 × 100 × 13.6 mm with the socket's mouth at the bottom.
- `side = "left"` mirrors it; the flat face goes against the head on either side.
- The hook is a rounded rod 7 mm wide and 6 mm thick, the socket 16 mm wide, with no fins and no openings other than the bore.

## Printing

It prints lying on its flat face. Every section is cut flat where its surface reaches 45°, so apart from the bore's short roof nothing overhangs and it needs no supports; the hook bends within a layer rather than across one. PLA with enough walls to print solid; the socket's walls are at least 3 mm.
