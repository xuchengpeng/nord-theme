;;; nord-theme.el --- Nord theme -*- lexical-binding: t; -*-

;; Package-Requires: ((emacs "29.1") (modus-themes "5.0.0"))
;; Keywords: faces, themes

;;; Commentary:
;;; A Nord theme implemented as a derivative of the Modus themes.
;;; Color roles follow the official Nord documentation:
;;; https://www.nordtheme.com/docs/colors-and-palettes
;;; Code:

(require 'cl-lib)
(require 'subr-x)
(require 'modus-themes)

(defgroup nord-theme nil
  "Nord theme."
  :group 'faces)

(defconst nord-base-colors
  '(
    ;; Polar Night
    (nord0 "#2e3440")
    (nord1 "#3b4252")
    (nord2 "#434c5e")
    (nord3 "#4c566a")
    ;; Snow Storm
    (nord4 "#d8dee9")
    (nord5 "#e5e9f0")
    (nord6 "#eceff4")
    ;; Frost
    (nord7 "#8fbcbb")
    (nord8 "#88c0d0")
    (nord9 "#81a1c1")
    (nord10 "#5e81ac")
    ;; Aurora
    (nord11 "#bf616a")
    (nord12 "#d08770")
    (nord13 "#ebcb8b")
    (nord14 "#a3be8c")
    (nord15 "#b48ead"))
  "Nord base colors.")

(defconst nord-color-mappings
  '((bg-main nord0) ; nord0 background
    (fg-main nord6) ; nord6 plain text and brackets
    (bg-dim nord1) ; nord1 panels, popups, status bars
    (bg-alt nord2) ; nord2 brighter alternate background
    (fg-dim nord5) ; nord5 subtle UI text
    (fg-alt nord4) ; nord4 variables, constants, attributes, fields
    (bg-active nord2) ; nord2 active line and selection
    (bg-inactive nord1) ; nord1
    (border nord1) ; nord1 borders

    (red nord11)
    (red-warmer nord12)
    (red-cooler nord15)
    (red-faint nord11)
    (red-intense nord11)
    (green nord14)
    (green-warmer nord13)
    (green-cooler nord7)
    (green-faint nord14)
    (green-intense nord14)
    (yellow nord13)
    (yellow-warmer nord12)
    (yellow-cooler nord14)
    (yellow-faint nord13)
    (yellow-intense nord13)
    (blue nord9)
    (blue-warmer nord8)
    (blue-cooler nord10)
    (blue-faint nord9)
    (blue-intense nord9)
    (magenta nord15)
    (magenta-warmer nord12)
    (magenta-cooler nord9)
    (magenta-faint nord15)
    (magenta-intense nord15)
    (cyan nord8)
    (cyan-warmer nord7)
    (cyan-cooler nord9)
    (cyan-faint nord8)
    (cyan-intense nord8)

    ;; Background blends over nord0
    (bg-red-intense nord11 0.25) ; nord11 25% over nord0
    (bg-red-subtle nord11 0.15) ; nord11 15% over nord0
    (bg-red-nuanced nord11 0.10) ; nord11 10% over nord0
    (bg-green-intense nord14 0.25) ; nord14 25% over nord0
    (bg-green-subtle nord14 0.15) ; nord14 15% over nord0
    (bg-green-nuanced nord14 0.10) ; nord14 10% over nord0
    (bg-yellow-intense nord13 0.25) ; nord13 25% over nord0
    (bg-yellow-subtle nord13 0.15) ; nord13 15% over nord0
    (bg-yellow-nuanced nord13 0.10) ; nord13 10% over nord0
    (bg-blue-intense nord9 0.25) ; nord9 25% over nord0
    (bg-blue-subtle nord9 0.15) ; nord9 15% over nord0
    (bg-blue-nuanced nord9 0.10) ; nord9 10% over nord0
    (bg-magenta-intense nord15 0.25) ; nord15 25% over nord0
    (bg-magenta-subtle nord15 0.15) ; nord15 15% over nord0
    (bg-magenta-nuanced nord15 0.10) ; nord15 10% over nord0
    (bg-cyan-intense nord8 0.25) ; nord8 25% over nord0
    (bg-cyan-subtle nord8 0.15) ; nord8 15% over nord0
    (bg-cyan-nuanced nord8 0.10) ; nord8 10% over nord0
    (bg-err nord11 0.20) ; nord11 20% over nord0
    (bg-warning nord13 0.20) ; nord13 20% over nord0
    (bg-info nord8 0.20) ; nord8 20% over nord0
    (bg-added nord14 0.20) ; nord14 20% over nord0
    (bg-added-faint nord14 0.10) ; nord14 10% over nord0
    (bg-added-refine nord14 0.30) ; nord14 30% over nord0
    (bg-changed nord13 0.20) ; nord13 20% over nord0
    (bg-changed-faint nord13 0.10) ; nord13 10% over nord0
    (bg-changed-refine nord13 0.30) ; nord13 30% over nord0
    (bg-removed nord11 0.20) ; nord11 20% over nord0
    (bg-removed-faint nord11 0.10) ; nord11 10% over nord0
    (bg-removed-refine nord11 0.30)) ; nord11 30% over nord0
  "Mapping of Modus palette names to Nord base colors.")

(defun nord--resolve-color (name)
  "Return the hex value of Nord base color NAME."
  (or (car (alist-get name nord-base-colors))
      (error "Nord palette lacks `%s'" name)))

(defconst nord-palette-partial
  (append
   nord-base-colors
   (cl-loop for (name color alpha) in nord-color-mappings
            collect (list name
                          (if alpha
                              (modus-themes-generate-color-blend
                               (nord--resolve-color color)
                               (nord--resolve-color 'nord0)
                               alpha)
                            (nord--resolve-color color)))))
  "Nord palette entries.")

(defconst nord-palette-mappings
  '((fringe unspecified)
    (fg-region unspecified)
    (bg-diff-context nord0)

    (bg-tab-bar bg-alt)
    (bg-tab-current bg-main)
    (bg-tab-other bg-inactive)

    (fg-link-symbolic nord7)
    (underline-link nord8)
    (underline-link-visited nord9)
    (underline-link-symbolic nord7)

    (bg-mode-line-active bg-alt)
    (fg-mode-line-active fg-main)
    (bg-mode-line-inactive bg-main)
    (fg-mode-line-inactive fg-dim)
    (border-mode-line-active nord1)
    (border-mode-line-inactive nord0)

    (bg-line-number-active unspecified)
    (fg-line-number-active nord8)
    (bg-line-number-inactive unspecified)
    (fg-line-number-inactive nord3)

    (cursor nord4)
    (bg-completion nord2)
    (bg-popup nord1)
    (bg-hover nord2)
    (bg-hover-secondary nord1)
    (bg-hl-line nord2)
    (bg-region nord2)
    (bg-paren-match nord2)
    (bg-paren-expression nord2)
    (fg-paren-match nord8)
    (underline-paren-match unspecified)

    (bg-prominent-err bg-err)
    (bg-prominent-warning bg-warning)
    (bg-prominent-note bg-info)
    (fg-prominent-err err)
    (fg-prominent-warning warning)
    (fg-prominent-note info)

    (bg-space unspecified)
    (fg-space nord3)

    (bg-active-argument bg-warning)
    (fg-active-argument warning)
    (bg-active-value bg-info)
    (fg-active-value info)

    (bg-mark-delete bg-err)
    (fg-mark-delete err)
    (bg-mark-select bg-info)
    (fg-mark-select info)
    (bg-mark-other bg-warning)
    (fg-mark-other warning)

    (bg-search-current bg-cyan-intense)
    (fg-search-current fg-main)
    (bg-search-lazy bg-blue-intense)
    (fg-search-lazy fg-main)
    (bg-search-static bg-yellow-nuanced)
    (fg-search-static fg-main)
    (bg-search-replace bg-yellow-subtle)
    (fg-search-replace fg-main)
    (bg-search-rx-group-0 bg-blue-subtle)
    (fg-search-rx-group-0 fg-main)
    (bg-search-rx-group-1 bg-green-subtle)
    (fg-search-rx-group-1 fg-main)
    (bg-search-rx-group-2 bg-red-subtle)
    (fg-search-rx-group-2 fg-main)
    (bg-search-rx-group-3 bg-magenta-subtle)
    (fg-search-rx-group-3 fg-main)

    (fg-completion-match-0 accent-0)
    (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2)
    (fg-completion-match-3 accent-3)

    (fg-heading-0 fg-main)
    (fg-heading-1 rainbow-0)
    (fg-heading-2 rainbow-1)
    (fg-heading-3 rainbow-2)
    (fg-heading-4 rainbow-3)
    (fg-heading-5 rainbow-4)
    (fg-heading-6 rainbow-5)
    (fg-heading-7 rainbow-6)
    (fg-heading-8 rainbow-7)

    (err nord11)
    (warning nord13)
    (info nord8)
    (underline-err nord11)
    (underline-warning nord13)
    (underline-note nord7)
    (modeline-err nord11)
    (modeline-warning nord13)
    (modeline-info nord8)

    (fg-link nord8)
    (fg-link-visited nord9)
    (name nord7)
    (keybind nord8)
    (identifier nord4)
    (fg-prompt nord8)

    (bracket nord6)
    (delimiter nord9)
    (docmarkup nord10)
    (number nord15)
    (operator nord9)
    (property nord4)
    (punctuation nord9)

    (builtin nord9)
    (comment nord3)
    (constant nord4)
    (fnname nord8)
    (fnname-call nord8)
    (keyword nord9)
    (preprocessor nord10)
    (docstring nord3)
    (string nord14)
    (type nord7)
    (variable nord4)
    (variable-use nord4)
    (rx-backslash nord13)
    (rx-construct nord13)

    (accent-0 nord8)
    (accent-1 nord7)
    (accent-2 nord9)
    (accent-3 nord10)

    (bg-added-fringe nord14)
    (fg-added nord14)
    (fg-added-intense nord14)
    (bg-changed-fringe nord13)
    (fg-changed nord13)
    (fg-changed-intense nord13)
    (bg-removed-fringe nord11)
    (fg-removed nord11)
    (fg-removed-intense nord11)

    (date-common nord8)
    (date-deadline nord11)
    (date-deadline-subtle nord11)
    (date-event nord4)
    (date-holiday nord12)
    (date-holiday-other nord8)
    (date-now nord6)
    (date-range nord4)
    (date-scheduled nord13)
    (date-scheduled-subtle nord13)
    (date-weekday nord8)
    (date-weekend nord15)

    (fg-prose-code nord8)
    (prose-done nord14)
    (fg-prose-macro nord10)
    (prose-metadata nord3)
    (prose-metadata-value nord4)
    (prose-table nord4)
    (prose-table-formula nord15)
    (prose-tag nord9)
    (prose-todo nord12)
    (fg-prose-verbatim nord14)

    (mail-cite-0 nord8)
    (mail-cite-1 nord7)
    (mail-cite-2 nord9)
    (mail-cite-3 nord10)
    (mail-part nord8)
    (mail-recipient nord8)
    (mail-subject nord6)
    (mail-other nord5)

    (rainbow-0 nord8)
    (rainbow-1 nord7)
    (rainbow-2 nord9)
    (rainbow-3 nord10)
    (rainbow-4 nord14)
    (rainbow-5 nord15)
    (rainbow-6 nord13)
    (rainbow-7 nord12)
    (rainbow-8 nord11))
  "Nord palette mappings.")

(defconst nord-palette
  (modus-themes-generate-palette
   nord-palette-partial
   nil
   nil
   nord-palette-mappings)
  "Complete Modus palette for the Nord theme.")

(defcustom nord-palette-overrides nil
  "Overrides for `nord-palette'."
  :group 'nord-theme
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(defconst nord-custom-faces
  '(`(success ((,c :inherit modus-themes-bold :foreground ,nord14))))
  "Custom faces for the Nord theme.")

(modus-themes-theme
 'nord
 'nord-theme
 "Nord theme based on the official Polar Night, Snow Storm, Frost, and Aurora palettes."
 'dark
 'nord-palette
 nil
 'nord-palette-overrides
 'nord-custom-faces)

;;;; Add theme from package to path

;;;###autoload
(when load-file-name
  (let ((dir (file-name-directory load-file-name)))
    (unless (equal dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path dir))))

(provide 'nord-theme)
;;; nord-theme.el ends here
