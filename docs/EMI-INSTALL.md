# Publishing the EMI build

Users read `dists/emi/INSTALL.md`, which the workflow copies into each zip.

To publish a new build:

```bash
git tag emi-2
git push origin emi-2
```

The `EMI release` workflow builds both platforms and attaches the zips to a
Release named after the tag. Run it by hand from the Actions tab to build
without publishing.
