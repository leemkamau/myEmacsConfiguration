;;controls how we search,navigate and autocomplete in emacs  -*- lexical-binding: t; -*-

;;consult -> provides enhanced searching and navigation commands
(use-package consult
  :ensure t
  :bind
  ;;hook (functions) -> a list of functions that Emacs executes when an event occurs
  ;;syntax
  ;;:hook
  ;;(event applied/context . function to be executed)
  (("C-x b" . consult-buffer)
   ("C-x 4 b" . consult-buffer-other-window)
   ("M-y" . consult-yank-pop)
   ("M-g g" . consult-goto-line)
   ("M-g M-g" . consult-goto-line)
   ("M-s l" . consult-line)
   ("M-s L" . consult-line-multi)
   ("C-c h" . consult-history)
   ("C-c m" . consult-mode-command)
   ("C-c k" . consult-kmacro)
   ("C-x r b" . consult-bookmark)
   ("C-x p b" . consult-project-buffer))
  :config
  (setq consult-preview-key '(:debounce 0.3 any))) ;;wait for 0.3s before showing live previews

;;vertico -> provides a vertical completion interface in the minibuffer
(use-package vertico
  :ensure t
  :init
  (vertico-mode 1)
  :custom
  (vertico-cycle t) ;;allow cycling of the referenced words
  (vertico-resize t) ;;resize completion window
  (vertico-count 15));;display upto 15 words

;;orderless -> completion matching
(use-package orderless
  :ensure t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-overrides
   '((file (styles basic partial-completion))))
  )

;;marginalia -> adds useful annotations i.e fileinformation and metadata
(use-package marginalia
  :ensure t
  :init
  (marginalia-mode 1)
  :bind
  (:map minibuffer-local-map
        ("M-A" . marginalia-cycle)))

;;Corfu -> displays completion canidates directly in the buffer(in a popup)
(use-package corfu
  :ensure t
  :init
  (global-corfu-mode 1) ;;enable corfu globally
  :custom
  (corfu-auto t) ;;auto suggestions
  (corfu-auto-delay 0.2) ;;wait for 0.2s before displaying suggestions
  (corfu-auto-prefix 2) ;;atleast two characters
  (corfu-cycle t)
  (corfu-preselect 'prompt) ;;don't automatically select the first suggestion
  (corfu-quit-no-match t) ;;close popup if there are no matching canidates
  )

;;cape -> additional completion sources
(use-package cape
  :ensure t
  :init
  (add-to-list 'completion-at-point-functions #'cape-file)
  ;;use existing buffers for autocompletion suggestions
  (add-to-list 'completion-at-point-functions #'cape-dabbrev))
  
(provide 'completion) ;;make the file available to our main config file
