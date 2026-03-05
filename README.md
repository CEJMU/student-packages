This is the package repository that holds public/student typst templates of the CE group. 

DO NOT USE THIS REPOSITORY TO MAKE CHANGES TO THE TEMPLATE.
The templates are copied over from the template repository to this package repository.

# Installation

just clone the repository with `git clone ...` into the according following folders:

- Windows: %APPDATA%\typst\packages\
- macOS: ~/Library/Application Support/typst/packages/
- Linux: ~/.local/share/typst/packages/

E.g., for Linux:

```bash
git clone git@gitlab2.informatik.uni-wuerzburg.de:ce/ci/typst/student-packages.git ~/.local/share/typst/packages/ce
```

# Usage

Use a template like this: 

```bash
typst init @ce/thesis <thesis_name>
```
# Updates

```
git pull
```

