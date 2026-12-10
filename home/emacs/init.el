;;; init.el --- My Emacs configuration -*- lexical-binding: t; -*-

;; -------------------------------------
;; Load config.org
;; -------------------------------------
(require 'config)

(defun byte-compile-init-file ()
  "Byte-compile init.el and restart Emacs."
  (interactive)
  (byte-compile-file (concat user-emacs-directory "init.el"))
  (restart-emacs))

