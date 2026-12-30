;;our main emacs configuration file -> responsible for loading our configuration modules  -*- lexical-binding: t; -*-


(add-to-list 'load-path ;;contains directories to our Lisp files
             (expand-file-name "lisp" user-emacs-directory))

;;load our lisp modules
(require 'packages) ;;package managment -> loads the emacs package managment system
(require 'my-dashboard) ;;startup dashboard
(require 'ui) ;;appearance of the editor
(require 'completion) ;;controls how we search,navigate and autocomplete in emacs
(require 'projects) ;;project managment -> project detection and navigation
(require 'programming-tools) ;;tools used in the development enviroment
(require 'git) ;;git functions
(require 'nixos-managment) ;;nixos managment inside emacs
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   '(all-the-icons all-the-icons-nerd-fonts cape consult corfu dashboard
                   diff-hl doom-modeline forge helpful marginalia
                   modus-themes nix-mode orderless rainbow-delimeters
                   rainbow-delimiters treemacs treemacs-nerd-icons
                   vertico)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(dashboard-heading ((t (:foreground "A1D0FC" :weight bold)))))
