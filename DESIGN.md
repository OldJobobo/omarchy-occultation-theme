# Occultation · Design notes

## A city rehearses an eclipse

The people on the salt plain have a practical problem. Everything they know can sleep except the sun. The most expensive thing their city makes is a second of shade.

The rite came first. That gave the costume maker, the architect and the instrument maker the same drawing to work from. Divide a round body with one fine cut. From the foot of the stair the cut holds a strip of sky and the sun. On the mask it is barely wide enough to catch a fingernail. The last two pictures put the cut at the same height on the [contact sheet](wallpaper-contact-sheet.jpg), so that the brass in one room and the sun outside it can be compared directly.

There are seven figures in the overhead shot. Two of their shadows end in the cloth.

## The print

The film and its transfer history are fiction. The aim was to suggest a 1972 location shoot with a painted extension above the set, a very good costume department and a later transfer from a worn print. The camera has weight. The steps lose definition as they climb into the light. There are small dents in the brass and the hems pick up salt.

The first two ImageGen studies established the distance between the wide exterior and the close view inside the hood. Those frames guided the later shots. The middle of the sequence belongs to the cloth, a single change of direction in a world of hard edges. The chamber gives the eye time to adjust before the cut back outside.

Each source measured 1672 × 941. A local Upscayl pass with 4xNomos8kSC supplied fine luminance detail. Blending just that band back into the original kept the soft folds, pores in the wall and long areas of air. The mask reflection needed a small repair along the distant parapet. The clean 16∶9 masters were made at 3840 × 2160 before color timing.

The transfer was made in Chromoth 0.4.0 from those five clean masters. A single 33 × 33 × 33 color table times the picture. The deepest shadows turn violet. A separate response for brass keeps the sun warm in the mask, even as the sky in the same reflection turns blue. The salt picks up a little pink at the horizon.

A narrow band of red halation sits inside a much wider amber glow. The stair needed less diffusion than the other shots. Raising the threshold leaves a rim of light around the sun and keeps the distant treads and brass masks distinct. The salt takes on a pink cast where light bounces off the cloth. In the chamber the same glass catches the oscilloscope and carries a little of its light past the edge of the tube.

The video pass gives the two chroma channels different horizontal bandwidths. A faint delayed copy follows bright edges. A little color drift, a few traces of oxide loss and a softly refilmed 360-line raster survive in the final print. The transfer uses a different field of grain and tape noise for each shot. Those marks hold still during playback. The lettering and lines of the desktop stay sharp.

The five stills are progressive sRGB JPEGs with 4∶4∶4 sampling. The sky on 01 leaves room for a tall editor window. On a centered 32∶9 crop the sun can fall above the frame. The mask in 02 and the instrument in 04 hold up best at that width.

## Light on the desk

[The palette](occultation-base24.yaml) starts between two patches of darkness in the instrument room, `#1C0C19` and `#23101B`. Those samples came from the first transfer, before the final violet lift. The underside of the gate carries the same plum. The low end cools towards violet as it darkens. The other end warms through fired salt and undyed cotton.

| Role | Ink | Contrast on its surface |
| --- | --- | ---: |
| Main text on Plum Emulsion | `#EED9BE` on `#200E1D` | 13.40∶1 |
| Main text on Red Lacquer | `#EED9BE` on `#301527` | 12.12∶1 |
| Selection | `#FFF7DE` on `#54223C` | 11.74∶1 |
| Comments and line numbers | `#845464` on `#200E1D` | 3.01∶1 |
| Solar Orange | `#FF783B` on `#200E1D` | 7.01∶1 |
| Error, warning, success, information | Carmine Lamp, Beaten Gold, Olive Glass, Salt Sky on `#200E1D` | 6.73, 9.76, 8.83, 8.22∶1 |

Ratios use sRGB relative luminance at full opacity. Ash Rose is deliberately quiet. Fired Salt (`#C9A795`, 8.27∶1) carries secondary text that needs to be read. All eight core accents clear 6∶1 on the raised surface and 4.5∶1 over Wine Filter. That last check matters when an editor keeps syntax colors inside a selection.

[The Omarchy palette](colors.toml) carries all 24 values, the short aliases and 16 ANSI entries. Every bright companion gains lightness. Blue leans into violet to keep it separate from the green trace on the scope. The lightest ivory and Gold Leaf carry the bar across the sky and wall. A clear bar still follows Omarchy’s wallpaper sampling and the user’s widget colors.

## Shell and applications

- The active frame concentrates eight stops into a band of light at 82°. The return edge goes red. Inactive frames use translucent Ash Rose. [The shell](shell.toml) repeats the slit as a one-pixel underline beneath the selected menu row, including app search results. A plum scrim keeps the salt flats out of the lettering.
- The btop gauges borrow their colors from the instrument room. For setups using THPM, the [GTK stylesheet](gtk.css) gives orange actions dark lettering on the same lacquer surfaces. The theme leaves terminal opacity and the choice of clear, glassy or solid bar to the user.
- Omarchy generates the terminal and editor configurations from the semantic colors. The live preview uses Foot and Neovim with Aether. The preview was captured from a locally linked working tree on Omarchy 4.6.0 and Hyprland 0.57.2. Only the three preview windows were set to full opacity. The shutter caught the dark body crossing the sun in the running loop.
- On this version a Git install regenerates Hyprland’s Lua from trusted templates. The active and inactive borders survive through the keys in `colors.toml`. A trusted local link also loads the supplied [Lua](hyprland.lua), including its 3 px border, 4 px corners, 7/13 px gaps, short opening curve, softened plum shadow and two-pass blur.

## Projection

The silent H.264 High files use 2560 × 1440 at 24 fps, limited-range BT.709, 4∶2∶0 and fast start. Each oMorph scene uses eight samples and a shutter fraction of 0.46. The 132-frame introduction starts on Plum Emulsion. A hairline describes the sun, exposes the wall and sends a reflection down the five masks. The final decoded frame matches the first frame of loop 01 exactly.

| Shot | What changes during the 192 frames | What holds still |
| --- | --- | --- |
| 01 | A dark body passes behind the gate. Light climbs the masks and a little salt lifts off the plain. | Both lips of the gate, all steps and figures |
| 02 | A narrow highlight follows the curved brass rim. | The pleats, seam and reflected procession |
| 03 | Light follows the bends of the silk and picks up its creases. | Cloth edges, cast shadows, hems and salt cracks |
| 04 | The phosphor trace deflects, two lamps dip in sequence, dust catches the light and the sphere answers. | The dial faces, housing, reflection and wall |
| 05 | The bright line closes from both ends. The corona and dust continue through the pause. | The limb of the sun, mountains, fins and three observers |

Each shot starts from its finished JPEG. The world is sampled at fixed coordinates. Masks confine changes to the light and dust. The moving trace on the oscilloscope uses the light profile measured across the middle of the photographed trace. Each lamp takes a little of its flare with it when it goes out. The final eclipse holds its minimum for frames 84–107 inclusive, exactly one second. The trace under the instrument on the contact sheet plots the light measured at the center of that eclipse.

Before encoding, every protected loop pixel stayed unchanged. The decoded loops showed small codec differences near mask edges, up to five luma levels on the protected side. Whole-pixel registration held across 603 landmark checks. The largest decoded RGB wrap difference averaged 0.211 levels or less on a 0–255 scale. The opening and first loop had zero measured framing offset from the still.

## Printed matter

The first three letters of OCCULTATION are three views of the sun. The O closes the circle and each C takes a bite out of it. A strip of bare paper cuts through the entire title at the height of the slit in the mask. The same drawing appears in reverse on the dark contact sheet. The [photometer](palette-card.png) puts ten densities on one half of the wheel and eight pigments with six bright returns on the other. Chromoth letterpress relief touches the paper and illustration. Separate plates carry the color targets and lettering. All 24 sample centers match the scheme exactly. The contact prints use the complete stills with their original proportions.
