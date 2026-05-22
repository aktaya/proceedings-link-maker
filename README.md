# proceeding-link-maker

Generate an `index.html` with links for all PDFs.

## Requirement

- `pdfinfo` command (from Poppler)

## Directory layout

Place `mklink.sh` in the same directory as the `papers/` folder:

```text
.
├── mklink.sh
└── papers/
  ├── paper1.pdf
  ├── paper2.pdf
  └── ...
```

## Usage

```bash
chmod +x mklink.sh
./mklink.sh
```

## Output

- `index.html` is generated in the current directory.