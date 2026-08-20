;; -------------------------------------
;; Load config.org
;; -------------------------------------
(eval-when-compile
  (require 'org)
  (org-babel-tangle-file (expand-file-name "config.org" user-emacs-directory))
  (byte-compile-file (expand-file-name "config.el" user-emacs-directory)))

(add-to-list 'load-path user-emacs-directory)
(require 'config)

(defun byte-compile-init-file ()
  "Byte-compile init.el and restart Emacs."
  (interactive)
  (byte-compile-file (concat user-emacs-directory "init.el"))
  (restart-emacs))
