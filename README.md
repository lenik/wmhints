wmhints
=======

`wmhints` is a small X11 utility to inspect and modify Motif window manager
decoration hints (borders, titlebar, menu, minimize/maximize buttons, etc.)
for an existing top–level window.

It ships two binaries:

- `wmhints` – fine–grained control over individual decoration flags.
- `window-decorations` – simple helper to toggle all decorations.

Build & install
---------------

### With Meson (recommended)

From the `wmhints` source directory:

```sh
meson setup build
meson compile -C build
meson install -C build
```

You will need development packages for:

- `glib-2.0`
- `x11`
- `bas-c` (libbas-c)

### On Debian

To build the Debian package from the `x11/wmhints` directory:

```sh
dpkg-buildpackage -us -uc
```

This will produce a `wmhints` `.deb` that can be installed with `dpkg -i`.

Usage
-----

### wmhints

Basic syntax:

```sh
wmhints -w WINDOW-ID [OPTIONS] decorations...
```

- `-w, --window` – target window ID (hex `0x123456` or decimal).
- `-s, --set` – set decorations to the given set (default).
- `-c, --clear` – clear the given decorations from the current set.
- `-t, --toggle` – toggle the given decorations.

Decoration names:

- `border`
- `decorations` (all)
- `menu`
- `minimize`
- `maximize`
- `resizeh`
- `title`

Example – remove titlebar and borders:

```sh
wmhints -w 0x123456 -c border title
```

Example – toggle all decorations:

```sh
wmhints -w 0x123456 -t decorations
```

### window-decorations

`window-decorations` is a simpler helper to toggle all decorations for a
single window:

```sh
window-decorations 0x123456
```

License
-------

`wmhints` is distributed under the terms described in the source files and
Debian packaging metadata. See `debian/copyright`.

