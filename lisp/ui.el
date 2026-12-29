;;UI -> appearance and editor settings  -*- lexical-binding: t; -*-

;;Font -> JetBrainsMono Nerd Font
(set-face-attribute 'default nil
                    :font "JetBrainsMono Nerd Font"
                    :height 110)

;;remove unneeded gui elements
(when (fboundp 'tool-bar-mode)
  (tool-bar-mode -1)) ;;remove the toolbar
(when (fboundp 'scroll-bar-mode)
  (scroll-bar-mode -1)) ;;remove the scrollbar
(menu-bar-mode -1) ;;remove the menu bar
(setq inhibit-startup-screen t) ;;disable the default startup screen

;;enabled editor features
(show-paren-mode 1) ;;highlight matching parentheses
(size-indication-mode 1) ;;display file size in the mode line
(column-number-mode 1) ;;display the current column number
(global-display-line-numbers-mode 1) ;;displa line numbers on all buffers
(global-hl-line-mode 1) ;;highlight the line where the cursor is
(electric-pair-mode 1) ;;insert matching parentheses and brackets
(global-auto-revert-mode) ;;update buffers when files change externally
(delete-selection-mode 1) ;;allow typing over selected text
(save-place-mode 1) ;;remember cursor positions between sessions
(savehist-mode 1) ;;remember minibuffer command history
(recentf-mode 1)  ;;remember recently opened files
(setq-default show-trailing-whitespace t) ;;display trailing whitespace
(setq-default cursor-type 'bar) ;;slimmed cursor -box,hbar,bar
(blink-cursor-mode -1) ;;disable blinking cursor
(setq-default line-spacing 2) ;;space between lines
(setq frame-title-format "%b - Emacs") ;;window title format
(setq scroll-margin 3 ;;scrolling action
      scroll-conservatively 100)
(setq window-divider-default-places 'right-only ;;show boundaries
      window-divider-default-right-width 1)
(window-divider-mode 1)
(fringe-mode 8)
(when (fboundp 'pixel-scroll-precision-mode) ;;enable smooth scrolling
  (pixel-scroll-precision-mode 1))



;;indentation
(setq-default indent-tabs-mode nil) ;;use spaces instead of literal tab
(setq-default tab-width 2) ;;use 2 spaces during indentation

(fset 'yes-or-no-p 'y-or-n-p) ;;replace yes/no prompts with y/n

;;custome theme -> built ontop of modus vivendi dark theme
(use-package modus-themes
  :ensure t ;;BUG-> nil
  :init
  (setq modus-themes-italic-constructs t
        modus-themes-bold-constructs t

        ;;color pallete
        modus-themes-common-palette-overrides
        '((bg-main "#071522")
          (bg-dim "#0B1B2A")
          (bg-active "#1C3045")
          (bg-inactive "#102131")

          (fg-main "#E6F1FC")
          (fg-dim "#A8BED2")

          ;; Main icy-blue accents.
          (blue "#A1D0FC")
          (blue-warmer "#78B9F0")
          (cyan "#8BE9FD")

          ;; Syntax highlighting colors.
          (green "#A6E3A1")
          (yellow "#F9E2AF")
          (red "#F38BA8")
          (magenta "#CBA6F7")
          ))
  :config
  (load-theme 'modus-vivendi t)) ;;load our custom theme

;;dashboard heading appearance
(with-eval-after-load 'dashboard
  (custom-set-faces
   '(dashboard-heading
     ((t (:foreground "A1D0FC"
                      :weight bold))))))


;;whichkey -> displays availabel shortcuts after you start pressing a key sequence
(use-package which-key
  :init
  (which-key-mode 1)
  :custom
  ;;whichkey settings
  (which-key-idle-delay 0.5)
  (whick-key-popup-type 'side-window)
  (which-key-side-window-location 'bottom)
  (which-key-side-window-max-height 0.25)
  (which-key-sort-order #'which-key-order-alpha)
  (which-key-max-description-length 35))

;;DOOM MODELINE -> will give more information about the current buffer

;;icon package for a more stylish appearance
(use-package all-the-icons
  :ensure t)

(use-package doom-modeline
  :ensure t
  :init
  (doom-modeline-mode 1)
  :custom
  (doom-modeline-height 30)
  (doom-modeline-bar-width 4)
  ;;enable icons
  (doom-modeline-icon t)
  (doom-modeline-major-mode-color-icon t)
  (doom-modeline-buffer-state-icont t)
  ;;additional customizations
  (doom-modeline-enable-word-count t)
  (doom-modeline-workspace-name t)
  (doom-modeline-vcs-max-length 20)
  )

;;color nested parentheses
(use-package rainbow-delimiters
  :ensure t
  :hook
  (prog-mode . rainbow-delimiters-mode))

;;highlight important notes
(use-package hl-todo
  :ensure t
  :hook
  (prog-mode . hl-todo-mode)
  :config
  (setq hl-todo-keyword-faces
        '(("TODO" . "#A1D0FC ")
          ("FIXME" . "#FF6C6B")
          ("BUG" . "#FF6C6B")
          ("NOTE" . "#98BE65")
          ("HACK" . "#C678DD"))))

;;clean nested blocks
(use-package highlight-indent-guides
  :ensure t
  :hook
  (prog-mode . highlight-indent-guides-mode)
  :custom
  (highlight-indent-guides-method 'character)
  (highlight-indent-guides-character ?|)
  (highlight-indent-guides-responsive 'top))

(provide 'ui) ;;make it available to our main config file init.el
