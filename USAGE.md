
# Usage
Clean output directory
```bash
make clean
```

Build a `.txt` version of the CV
```bash
make build-txt
```

Build a `.html` version of the CV
```bash
make build-html
```

Build a `.pdf` version of the CV
```bash
make build-pdf
```

Build a `.docx` version of the CV
```bash
make build-docx
```

Copy `index.md` to `README.md` (they must stay identical)
```bash
make sync
```

Build all the formats. (Syncs `README.md` and cleans the output directory first)
```bash
make build
```

Build another source file, e.g. a tailored CV
```bash
make build-pdf build-docx SRC=output/tailored/acme.md NAME=tailored/acme
```