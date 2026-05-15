# BRUFACE Master Thesis Template

LaTeX template for BRUFACE/VUB/ULB master theses.

This template includes a local BRUFACE title-page style in `Style/bruface.sty`
and VUB/ULB color helpers in `Style/vubprivate.sty`. These files are based on
or adapted from Ruben De Smet's `texlive-vub` project:
<https://gitlab.com/rubdos/texlive-vub>.

## Main Files

- `main.tex`: thesis entry point.
- `Content/NewDivision.tex`: ordered chapter map used by `main.tex`.
- `Content/00_FrontMatter/`: abstract, acknowledgements, abbreviations, and symbols.
- `Content/Chapters/`: thesis chapter sources, numbered in reading order.
- `Content/Bibliography/`: BibLaTeX database.
- `Style/`: local VUB/Bruface style files and institutional logos.
- `Content/Images/`: figures, TikZ sources, and tables, organised in one subfolder per chapter (e.g. `Content/Images/1.0_Introduction/`, `Content/Images/2.0_State_of_the_Art/`).
- `Snapshots/`: archived PDF versions (optional).
- `Meta/`: review notes and revision planning material (optional).
- `Build/`: generated LaTeX auxiliary files. This folder is ignored by Git.

## Compile

Use `latexmk` from the repository root:

```sh
latexmk main.tex
```

The project `.latexmkrc` keeps auxiliary files in `Build/` and leaves the final PDF as `main.pdf` in the root folder.

To remove generated auxiliary files:

```sh
latexmk -c main.tex
```

## Notes

- Keep `main.tex` in the root folder; the compiled PDF is written there as `main.pdf`.
- Put your thesis text under the numbered files in `Content/Chapters/`.
- Keep `Content/NewDivision.tex` as the chapter-order index used by `main.tex`.
- Put title-page and theme assets under `Style/`.
- Put figures, TikZ sources, and tables under `Content/Images/<chapter-name>/`, mirroring the chapter numbering in `Content/Chapters/`.
- Put archived PDF snapshots under `Snapshots/`.
- Put working notes and review documents under `Meta/`.

## License

The LaTeX template source listed in `MANIFEST.md` is distributed under the
LaTeX Project Public License (LPPL), version 1.3c or later. See `LICENSE`.

This repository contains modified/adapted material from `texlive-vub`, which is
copyright 2016-2020 Ruben De Smet and distributed under the LPPL. The original
project identifies Ruben De Smet as the Current Maintainer of `texlive-vub`.
This repository is an independent BRUFACE thesis template; it is not maintained
by, endorsed by, or supported by the original `texlive-vub` maintainer.

The local changes include:

- moving the package files into `Style/`;
- adding a BRUFACE-oriented title page in `Style/bruface.sty`;
- adding ULB/BRUFACE/VUB logo placement;
- keeping only the color/font helpers needed by the template in
  `Style/vubprivate.sty`;
- replacing thesis-specific files with reusable template structure.

Institutional logos and names may be protected by their respective owners'
copyrights, trademarks, or brand rules. They are included for use in compatible
BRUFACE/VUB/ULB thesis documents and are not relicensed beyond what their owners
permit.
