;;git integration with its development tools  -*- lexical-binding: t; -*-

;;magit -> poweful git interface inside emacs
(use-package magit
  :ensure t
  :bind
  ("C-x g" . magit-status)
  :commands
  (magit-status magit-blame))

;;forge -> integrates github and gitlab with magit
(use-package forge
  :ensure t
  :after magit
  )

;;diff-hl -> highlights changes on the left side of the window being edited
(use-package diff-hl
  :ensure t
  :init
  (global-diff-hl-mode 1))

(provide 'git)
