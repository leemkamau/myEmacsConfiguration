;;Package managment -> loads the following emacs package managment system  -*- lexical-binding: t; -*-

;;GNU ELPA -> for officisl GNU emacs packages
;;NonGNU -> Packages distributed outside GNU ELPA
;;MELPA -> Large commuity-maintained package repository

(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

;;use package -> avoids downloading the package lists unnecessarily on every startup
(unless (package-installed-p 'use-package)
  (package-refresh-contens)
  (package-install 'use-package))

(require 'use-package) ;;load use-package
(setq use-package-always-ensure t) ;;automatically install packages declared with use package

(provide 'packages) ;;make use-package available
