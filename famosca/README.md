# Famosca theme

The theme of the family tree at <https://famigliamosca.com/genealogia/>, which runs on
[webtrees](https://webtrees.net/) (online genealogy software).

It is the [Rural theme](https://github.com/jon48/webtrees-theme-rural) with three changes:

- the header image `famosca/header.png`;
- the page background colour `#413a20`;
- its own name, so it can be installed next to Rural.

## How this fork works

Everything specific to Famosca lives in this `famosca/` folder. The files of the original project are never
edited, so updating the fork cannot cause conflicts: press **Sync fork** on the GitHub page of this repository.

## Build

You need `bash`, `curl`, `unzip` and `zip`. Choose a
[Rural release](https://github.com/jon48/webtrees-theme-rural/releases) made for your webtrees version:

```bash
famosca/build.sh 2.2.6-v.2
```

The result is `build/famosca-theme.zip` (not kept in Git). The script stops with an error if Rural has changed
in a way that no longer matches the three changes above.

## Install or update

1. Back up `modules_v4/famosca-theme` on the server and move it out of `modules_v4`.
2. Unpack `famosca-theme.zip` into `modules_v4`. Keep the folder name `famosca-theme`: webtrees stores the
   default theme under that name.
3. Wait a minute and reload the site. If it does not open, put the old folder back.

Tested with webtrees 2.2.8, PHP 8.3 and Rural 2.2.6-v.2.

## Licence

GNU General Public License version 3, as the original theme. See [LICENSE.md](../LICENSE.md).
