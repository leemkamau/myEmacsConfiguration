;;project managment -> project detection and navigation  -*- lexical-binding: t; -*-

(use-package project
  :ensure nil
  :bind-keymap
  ("C-c p" . project-prefix-map))

;;treemacs -> graphical directory tree
(use-package treemacs
  :ensure t
  :defer t
  :bind
  ("C-c t" . treemacs)
  :config
  (setq treemacs-width 35)) ;;sidebar width

(provide 'projects)
