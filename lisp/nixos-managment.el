;;nixos integration with emacs workflow  -*- lexical-binding: t; -*-

;;backup files in ~/.emacs.d/backups
(setq backup-directory-alist
      (list
       (cons "." (expand-file-name "backups/" user-emacs-directory ))))

(setq make-backup-files t) ;;automatic backups
(setq auto-save-default t) ;;automatic saves

;;function opens an interctive terminal inside Emacs and rebuilds nixos
(defun my/nixos-rebuild-switch()
  "Open a terminal and run nixos-rebuild switch"
  (interactive)
  (let ((buffer
         (term "run/current-system/sw/bin/bash")))
    (with-current-buffer buffer ;;switch to the terminal buffer
      (term-send-raw-string ;;send command to the terminal
       "sudo nixos-rebuild switch\n"))))

;;keybind to nixos-rebuild switch in emacs
(global-set-key
 (kbd "C-c n r")
 #'my/nixos-rebuild-switch)

;;function to enable opening a file as root
(defun my/sudo-su(&optional filename)
  "Open a file with root privilages.
   Prompt fo file if filename is empty."
  (interactive)
  (let* ((file (or filename
                   (read-file-name "open file as root?: "
                                   "/" nil t)))
         (absolute-file (expand-file-name file "/")))
    (when (file-remote-p file)
      (user-error "This command expects a local file"))
    (find-file
     (concat "/sudo:root@localhost:"
             absolute-file))))


;;(global-set-key (lbf "") #'my/sudo-su) ;;shortcut

(provide 'nixos-managment)
