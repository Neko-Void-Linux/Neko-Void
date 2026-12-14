# Wallhaven

<<<<<<< HEAD
Browse [Wallhaven](https://wallhaven.cc), download a wallpaper into your Noctalia wallpaper directory, and apply it to all monitors.
=======
Browse [Wallhaven](https://wallhaven.cc), preview a wallpaper at full size, then save it to your Noctalia wallpaper directory and apply it to all monitors.
>>>>>>> 804dc72d (improve lxqt, niri, labwc, KDE, improve keybings & port lxqt to wayland)

## Plugin

| Field | Value |
| --- | --- |
| ID | `noctalia/wallhaven` |
| Entries | Panel: `browser`; bar widget: `wallhaven`; shortcut: `shortcut` |

## Usage

1. Enable the plugin in Settings → Plugins.
2. Add the `wallhaven` bar widget, the control center shortcut, or run:

   ```sh
   noctalia msg panel-toggle noctalia/wallhaven:browser
   ```

<<<<<<< HEAD
3. Search by tags, adjust category and purity filters, paginate results, then click a wallpaper to download and apply.
=======
3. Search by tags, adjust category and purity filters, paginate results (or click the page counter, type a page number, and press Enter), then click a wallpaper to preview it. **Apply** saves it and sets it as your wallpaper; **Back** discards it.
>>>>>>> 804dc72d (improve lxqt, niri, labwc, KDE, improve keybings & port lxqt to wayland)

## Settings

| Setting | Type | Default | Description |
| --- | --- | --- | --- |
| `api_key` | `string` | *(empty)* | Optional Wallhaven API key for higher rate limits and NSFW access. |
| `download_dir` | `folder` | *(empty)* | Optional download override; defaults to your configured wallpaper directory. |

<<<<<<< HEAD
Thumbnail previews are cached under `$XDG_STATE_HOME/noctalia/wallhaven/thumbs` (`~/.local/state/noctalia/wallhaven/thumbs` by default).

## Notes

=======
Thumbnails are cached under `$XDG_STATE_HOME/noctalia/wallhaven/thumbs` (`~/.local/state/noctalia/wallhaven/thumbs` by default). The full image being previewed is kept there too, until you apply or discard it; one left behind by a crash or reload is removed the next time the panel opens.

## Notes

- Requires plugin API 26.
- The panel close button respects `shell.show_close_buttons`; if the setting is missing, the button remains visible.
>>>>>>> 804dc72d (improve lxqt, niri, labwc, KDE, improve keybings & port lxqt to wayland)
- Requires network access (`[shell].offline_mode` must be off).
- NSFW results require a Wallhaven API key.
- Applied wallpapers use `noctalia.setWallpaper(path)` so they persist like any other wallpaper.
