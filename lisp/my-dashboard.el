;;dashboard displayed when emacs starts up  -*- lexical-binding: t; -*-

(use-package dashboard
  :ensure t
  :init
  (setq intial-buffer-choice
        (lambda ()
          (get-buffer-create "*dashboard*")))
  :config
  (setq dashboard-banner-logo-title
        "Emacs Workspace")
  (setq dashboard-startup-banner ;;setting up custom banner
        (expand-file-name "custom-ascii.txt" user-emacs-directory))

  ;;menu
  (setq dashboard-navigator-buttons
        '((nil
           (("Find File" ":f" (lambda (&rest _) (call-interactively #'find-file)))
            ("Projects" ":p" (lambda (&rest _) (call-interactively #'project-switch-project)))
            ("Recent Files" ":r" (lambda (&rest _) (recentf-open-files)))
            ("Magit" ":m" (lambda (&rest _) (call-interactively #'magit-status)))
        ;;  ("NixOS Config" "n" (lambda (&rest _) (find-file "/etc/nixos/configuration.nix")))
            ("Quit" "q" (lambda (&rest _) (save-buffers-kill-emacs)))))))
  
  ;;(setq dashboard-startup-banner 'official) ;;ascii,logo,none
  (setq dashboard-center-content t)
  (setq dashboard-show-shortcuts t)

  ;;sections in dashboard
  (setq dashboard-items
        '((recents . 5)
          (projects . 5)
          (bookmarks . 5)
          ))
  (setq dashboard-projects-backend 'project-el)
  (setq dashboard-set-file-icons t)
  ;;footer
  (setq dashboard-footer-icon "*")
  (setq dashboard-footer-messages
        '("What a drag."
          "Let's see."))
  (dashboard-setup-startup-hook))

(provide 'my-dashboard)
