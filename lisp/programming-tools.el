;;tools used in the development/programming enviroment  -*- lexical-binding: t;
;;-*-

;;eglot -> language server protocol
;;supports rust,c/c++.go,python
(use-package eglot
  :ensure nil
  :hook
  ((c-mode
    c++-mode
    rust-mode
    rust-ts-mode
    go-mode
    python-mode
    python-ts-mode) . eglot-ensure)
  :config
  (setq eglot-autoshutdown t) ;;stop when not needed
  ;;(setq eglot-extended-to-xref t)) ;;show docs

;;nixmode -> additional support for nix programming
(use-package nix-mode
  :ensure t
  :mode "\\.nix\\'"
  :hook(nix-mode . eglot-ensure))

;;lua mode -> additional support for lua
(use-package lua-mode
  :ensure t
  :mode "\\.lua\\'")

;;Improved documentation
(use-package helpful
  :ensure t
  :bind
  (("C-h f" . helpful-callable)
   ("C-h v" . helpful-variable)
   ("C-h k" . helpful-key)))

(provide 'programming-tools)
