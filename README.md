# nord-theme

A [Nord](https://www.nordtheme.com/) color theme for GNU Emacs, implemented as a derivative of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer).

The palette uses the official [Nord colors](https://www.nordtheme.com/docs/colors-and-palettes): Polar Night, Snow Storm, Frost, and Aurora. Semantic color roles follow the Nord documentation, including syntax highlighting, UI elements, diagnostics, and diffs.

## Install

Load the theme in your configuration:

```elisp
(use-package nord-theme
  :vc (:url "https://github.com/xuchengpeng/nord-theme")
  :config
  (modus-themes-load-theme 'nord))
```

Or add the directory to `custom-theme-load-path` and call `(load-theme 'nord t)`.

## Customize

Because the theme is built on Modus, you can customize it with palette overrides:

```elisp
(setq nord-palette-overrides '((bg-region nord3)))
```

See `modus-themes-common-palette-overrides` for the available mappings and their semantics.

To add support for faces of other packages or your own faces:

```elisp
(defun +nord-custom-faces (&rest _)
  (modus-themes-with-colors
    (custom-set-faces
     `(echo-bar-red-face ((t :foreground ,nord11)))
     `(echo-bar-green-face ((t :foreground ,nord14)))
     `(echo-bar-yellow-face ((t :foreground ,nord13)))
     `(echo-bar-blue-face ((t :foreground ,nord9)))
     `(echo-bar-cyan-face ((t :foreground ,nord8)))
     `(echo-bar-gray-face ((t :foreground ,nord3))))))
(add-hook 'modus-themes-after-load-theme-hook #'+nord-custom-faces)
```
