;;; init.el --- My Emacs configuration -*- lexical-binding: t; -*-

;; -------------------------------------
;; Load config.org
;; -------------------------------------
(eval-when-compile
  (require 'org)
  (org-babel-tangle-file (expand-file-name "lisp/config.org" user-emacs-directory))
  (byte-compile-file (expand-file-name "lisp/config.el" user-emacs-directory)))

(add-to-list 'load-path (expand-file-name "lisp" user-emacs-directory))
(require 'config)

(defun byte-compile-init-file ()
  "Byte-compile init.el and restart Emacs."
  (interactive)
  (byte-compile-file (concat user-emacs-directory "init.el"))
  (restart-emacs))

