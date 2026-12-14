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

(setq display-line-numbers-type 'relative)
(add-hook 'prog-mode-hook #'display-line-numbers-mode)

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
  (set-face-attribute 'line-number nil :background 'unspecified))

(setq-default scroll-conservatively 999)
(setq-default scroll-margin 8)

(setq-default line-spacing '(0.1 . 0.1))

(setopt treesit-enabled-modes t)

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
  (setq dashboard-image-extra-props '(:scale 0.5)))

(setq eldoc-idle-delay 0.1)

(electric-pair-mode 1)

(use-package fennel-mode
  :ensure t
  :mode "\\.fnl\\'")

(use-package toc-org
  :ensure t
  :hook (org-mode . toc-org-mode))

(setq org-hide-emphasis-markers t)

(use-package org-bullets
  :ensure t
  :hook (org-mode . org-bullets-mode))

(defvar my-nav-mode-map
  (let ((map (make-sparse-keymap)))
    (keymap-set map "M-h" #'backward-char)
    (keymap-set map "M-j" #'next-line)
    (keymap-set map "M-k" #'previous-line)
    (keymap-set map "M-l" #'forward-char)
    map)
  "Keymap for my navigation.")

(define-minor-mode my-nav-mode
  "Global minor mode for M-{hjkl} navigation."
  :init-value t
  :global t
  :keymap my-nav-mode-map)

(keymap-global-set "C-c s v" #'split-window-right)
(keymap-global-set "C-c s h" #'split-window-below)

(defvar-keymap my-window-navigation
  "h" #'windmove-left
  "l" #'windmove-right
  "j" #'windmove-down
  "k" #'windmove-up
  "c" #'delete-window
  "a" #'delete-other-windows)

(keymap-global-set "C-c w" my-window-navigation)

(defun insert-char-at (position char)
  (save-excursion
    (goto-char position)
    (insert char)))

(defun surround-word-with (a b)
  (let ((bounds (bounds-of-thing-at-point 'word)))
    (insert-char-at (cdr bounds) b)
    (insert-char-at (car bounds) a)))

(defun surround-word-with-quotes ()
  (surround-word-with "\"" "\""))

(defun surround-word-with-parens ()
  (surround-word-with "(" ")"))

(defun surround-word-with-square-brackets ()
  (surround-word-with "[" "]"))

(defun surround-word-with-triangle-brackets ()
  (surround-word-with "<" ">"))

(defun surround-word-with-braces ()
  (surround-word-with "{" "}"))


