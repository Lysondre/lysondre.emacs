;;; -*- lexical-binding: t; -*-

(setq custom-file (expand-file-name "custom.el" user-emacs-directory))
(load custom-file 'noerror)

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(package-initialize)

(tool-bar-mode 0)
(scroll-bar-mode 0)
(horizontal-scroll-bar-mode 0)
(setq inhibit-startup-screen t)
(add-to-list 'default-frame-alist '(internal-border-width . 15))

(setq display-line-numbers-type 'relative)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)
(add-to-list 'auto-mode-alist '("\\.m\\'" . octave-mode))


(set-face-attribute 'default nil
                    :font "JetBrainsMono Nerd Font"
                    :height 140
                    :weight 'medium)

(set-face-attribute 'fixed-pitch nil
		    :font "JetBrainsMono Nerd Font"
		    :height 140
		    :weight 'medium)

(set-face-attribute 'variable-pitch nil
		    :font "Inter"
		    :height 140)

(use-package catppuccin-theme
  :ensure t
  :config
  (setq catppuccin-flavor 'mocha)
  (load-theme 'catppuccin t)
  (set-background-color "#0E1215")
  (set-face-attribute 'fringe nil :background 'unspecified)
  (set-face-attribute 'line-number nil :background 'unspecified)
  (set-face-attribute 'mode-line nil :background "#1c2226")
  (set-face-attribute 'mode-line-inactive nil :background "#1c2226"))

(setq-default scroll-conservatively 999)
(setq-default scroll-margin 8)

(setq-default line-spacing '(0.1 . 0.1))

(setopt treesit-enabled-modes t)

(setq window-divider-default-places t
      window-divider-default-right-width 3
      window-divider-default-bottom-width 3)
(window-divider-mode 1)

(setq banner-image-placeholder-path (expand-file-name "banner-placeholder.txt" user-emacs-directory))
(setq banner-image-path (expand-file-name "Endfield_Industries.png" user-emacs-directory))

(use-package dashboard
  :ensure t
  :config
  (dashboard-setup-startup-hook)
  (setq initial-buffer-choice 'dashboard-open)
  (setq dashboard-startup-banner (cons banner-image-path banner-image-placeholder-path))
  (setq dashboard-center-content t)
  (setq dashboard-banner-logo-title "Welcome, Operator")
  (setq dashboard-image-extra-props '(:scale 0.5))
  (setq dashboard-items '((recents   . 5)
                          (projects  . 5)
                          (bookmarks . 5))))

(setq eldoc-idle-delay 0.1)

(electric-pair-mode 1)

(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups" user-emacs-directory))))

(setq backup-by-copying t
      delete-old-versions t
      kept-new-versions 6
      kept-old-versions 2
      version-control t)

(use-package fennel-mode
  :ensure t
  :mode "\\.fnl\\'")

(use-package toc-org
  :ensure t
  :hook (org-mode . toc-org-mode))

;; (setq org-hide-emphasis-markers t
;;       org-pretty-entities t
;;       org-ellipsis "…")

;; (use-package org-bullets
;;   :ensure t
;;   :hook (org-mode . org-bullets-mode))

;; I'm not sure I'm gonna ditch obsidian for org roam yet
;(use-package org-roam
;  :ensure t
;  :config
;  (setq org-roam-directory (file-truename "~/neolab"))
;  (org-roam-db-autosync-mode))

(use-package org-modern
  :ensure t
  :hook
  (org-mode . org-modern-mode)
  (org-agenda-finalize . org-modern-agenda))

(use-package ligature
  :ensure t
  :config
  (ligature-set-ligatures 'prog-mode '("|||>" "<|||" "<==>" "<!--" "####" "~~>" "***" "||=" "||>"
                                       ":::" "::=" "=:=" "===" "==>" "=!=" "=>>" "=<<" "=/=" "!=="
                                       "!!." ">=>" ">>=" ">>>" ">>-" ">->" "->>" "-->" "---" "-<<"
                                       "<~~" "<~>" "<*>" "<||" "<|>" "<$>" "<==" "<=>" "<=<" "<->"
                                       "<--" "<-<" "<<=" "<<-" "<<<" "<+>" "</>" "###" "#_(" "..<"
                                       "..." "+++" "/==" "///" "_|_" "www" "&&" "^=" "~~" "~@" "~="
                                       "~>" "~-" "**" "*>" "*/" "||" "|}" "|]" "|=" "|>" "|-" "{|"
                                       "[|" "]#" "::" ":=" ":>" ":<" "$>" "==" "=>" "!=" "!!" ">:"
                                       ">=" ">>" ">-" "-~" "-|" "->" "--" "-<" "<~" "<*" "<|" "<:"
                                       "<$" "<=" "<>" "<-" "<<" "<+" "</" "#{" "#[" "#:" "#=" "#!"
                                       "##" "#(" "#?" "#_" "%%" ".=" ".-" ".." ".?" "+>" "++" "?:"
                                       "?=" "?." "??" ";;" "/*" "/=" "/>" "//" "__" "~~" "(*" "*)"
                                       "\\\\" "://"))
  (global-ligature-mode t))

(defvar-keymap my/window-map
  :doc "Window management keymap"
  :prefix t
  "h" #'windmove-left
  "j" #'windmove-down
  "k" #'windmove-up
  "l" #'windmove-right
  "c" #'delete-window
  "a" #'delete-other-windows)

(defvar-keymap my/split-map
  :doc "Split creation keymap"
  :prefix t
  "v" #'split-window-right
  "h" #'split-window-below)

(defvar-keymap my/project-map
  :doc "Project navigation keymap"
  :prefix t
  "f" #'project-find-file
  "g" #'project-find-regexp
  "p" #'project-switch-project)

(defun meow-setup ()
  (setq meow-cheatsheet-layout meow-cheatsheet-layout-qwerty)
  (meow-motion-define-key
   '("j" . meow-next)
   '("k" . meow-prev)
   '("<escape>" . ignore))
  (meow-leader-define-key
   ;; Use SPC (0-9) for digit arguments.
   '("1" . meow-digit-argument)
   '("2" . meow-digit-argument)
   '("3" . meow-digit-argument)
   '("4" . meow-digit-argument)
   '("5" . meow-digit-argument)
   '("6" . meow-digit-argument)
   '("7" . meow-digit-argument)
   '("8" . meow-digit-argument)
   '("9" . meow-digit-argument)
   '("0" . meow-digit-argument)
   '("/" . meow-keypad-describe-key)
   '("?" . meow-cheatsheet)
   '("p" . my/project-map)
   '("s" . my/split-map)
   '("w" . my/window-map))
  (meow-normal-define-key
   '("0" . meow-expand-0)
   '("9" . meow-expand-9)
   '("8" . meow-expand-8)
   '("7" . meow-expand-7)
   '("6" . meow-expand-6)
   '("5" . meow-expand-5)
   '("4" . meow-expand-4)
   '("3" . meow-expand-3)
   '("2" . meow-expand-2)
   '("1" . meow-expand-1)
   '("-" . negative-argument)
   '(";" . meow-reverse)
   '("," . meow-inner-of-thing)
   '("." . meow-bounds-of-thing)
   '("[" . meow-beginning-of-thing)
   '("]" . meow-end-of-thing)
   '("a" . meow-append)
   '("A" . meow-open-below)
   '("b" . meow-back-word)
   '("B" . meow-back-symbol)
   '("c" . meow-change)
   '("d" . meow-kill)
   '("D" . meow-delete)
   '("e" . meow-next-word)
   '("E" . meow-next-symbol)
   '("f" . meow-find)
   '("g" . meow-cancel-selection)
   '("G" . meow-grab)
   '("h" . meow-left)
   '("H" . meow-left-expand)
   '("i" . meow-insert)
   '("I" . meow-open-above)
   '("j" . meow-next)
   '("J" . meow-next-expand)
   '("k" . meow-prev)
   '("K" . meow-prev-expand)
   '("l" . meow-right)
   '("L" . meow-right-expand)
   '("m" . meow-join)
   '("n" . meow-search)
   '("o" . meow-block)
   '("O" . meow-to-block)
   '("p" . meow-yank)
   '("q" . meow-quit)
   '("Q" . meow-goto-line)
   '("r" . meow-replace)
   '("R" . meow-swap-grab)
   '("s" . meow-kill)
   '("t" . meow-till)
   '("u" . meow-undo)
   '("U" . meow-undo-in-selection)
   '("/" . meow-visit)
   '("v" . meow-visit)
   '("V" . meow-line)
   '("w" . meow-mark-word)
   '("W" . meow-mark-symbol)
   '("x" . meow-line)
   '("X" . meow-goto-line)
   '("y" . meow-save)
   '("Y" . meow-sync-grab)
   '("z" . meow-pop-selection)
   '("'" . repeat)
   '("<escape>" . ignore)))

(use-package meow
  :ensure t
  :config
  (setq meow-use-clipboard t)
  (meow-setup)
  (meow-global-mode 1))

(use-package eglot
  :ensure t
  :hook
  ((c++-ts-mode . eglot-ensure)
   (c-ts-mode . eglot-ensure)
   (python-ts-mode . eglot-ensure)
   (fennel-mode . eglot-ensure)
   (lua-mode . eglot-ensure))
  :config
  (setq eglot-autoshutdown t)
  (setq eglot-sync-connect nil)
  (add-to-list 'eglot-ignored-server-capabilities :documentOnTypeFormattingProvider))

(setq-default indent-tabs-mode nil)
(setq-default tab-width 4)

(setq sh-basic-offset 4)
(setq sh-indentation 4)
(setq octave-block-offset 4)
(setq python-indent-offset 4)

(add-hook 'emacs-lisp-mode-hook #'flymake-mode)

(use-package corfu
  :ensure t
  :custom
  (corfu-auto t)
  (corfu-auto-delay 0.1)
  (corfu-auto-prefix 2)
  (corfu-cycle t)
  :init
  (global-corfu-mode))

(use-package eat
  :ensure t
  :hook (eshell-load . eat-eshell-mode))
