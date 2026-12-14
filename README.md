# Occultation

*Advent of Themes 2026 · December 17*

> The sun has no eyelids.
>
> Once a year the city goes out onto the salt to make shade for the sun.

A dark theme for **Omarchy 4.5+**, imagined as an eighties tape of a lost 1972 science fiction film. Someone has pencilled a single instruction on the cassette sleeve. *Allow one second of darkness.*

![The Occultation VHS cassette marked PAL 1986 beside its worn sleeve, with The Sun Stair printed above the pencil note.](occultation-vhs-1986.png)

## Preview

![Five ivory figures climb towards the sun as a dark disc crosses its face. Three plum windows leave the stair in view.](preview.png)

*Live at 2560 × 1440 with Neovim, Bash and btop. The preview uses opaque windows. Your opacity and layout settings stay in effect.*

## Install

The installer replaces any existing copy of Occultation and switches to it immediately. Save local changes first.

```bash
omarchy-theme-install https://github.com/OldJobobo/omarchy-occultation-theme
```

## Five exposures

![Contact prints of the staircase, the mirror, the cloth, the instrument and the eclipse](wallpaper-contact-sheet.jpg)

The [5½-second opening](backgrounds/intros/01-the-sun-stair.mp4) ends on the first frame of *The Sun Stair*. Each still has a silent eight-second loop at 2560 × 1440, 24 fps. The JPEGs work on their own.

<table>
<thead><tr><th align="left">3840 × 2160 still</th><th align="left">Motion</th></tr></thead>
<tbody>
<tr><td><a href="backgrounds/01-the-sun-stair.jpg">01 · The Sun Stair</a></td><td><a href="backgrounds/loops/01-the-sun-stair.mp4">A transit between the two leaves</a></td></tr>
<tr><td><a href="backgrounds/02-a-face-of-brass.jpg">02 · A Face of Brass</a></td><td><a href="backgrounds/loops/02-a-face-of-brass.mp4">Light along a rolled edge</a></td></tr>
<tr><td><a href="backgrounds/03-laying-the-shade.jpg">03 · Laying the Shade</a></td><td><a href="backgrounds/loops/03-laying-the-shade.mp4">A travelling gleam in the silk</a></td></tr>
<tr><td><a href="backgrounds/04-the-interval.jpg">04 · The Interval</a></td><td><a href="backgrounds/loops/04-the-interval.mp4">A pulse on the green glass</a></td></tr>
<tr><td><a href="backgrounds/05-a-second-of-night.jpg">05 · A Second of Night</a></td><td><a href="backgrounds/loops/05-a-second-of-night.mp4">The line draws shut</a></td></tr>
</tbody>
</table>

## The photometer

The dark side of the brass mirror gives the terminal its plum ground (`#200E1D`). Type takes the ivory of the mask lining (`#EED9BE`). A thread of sunlight runs through the orange border of the focused window.

![Solar photometer with 24 labelled Base24 filters surrounding a masked observer](palette-card.png)

[Omarchy colors](colors.toml) · [Base24 scheme](occultation-base24.yaml) · [Design and installation notes](DESIGN.md)

## Credits

An OldJobobo theme. The cassette photograph and film stills were made with OpenAI ImageGen. The stills were enlarged locally with Upscayl and given their VHS finish in Chromoth with a custom color table. Motion made with oMorph and FFmpeg. [MIT license](LICENSE).
