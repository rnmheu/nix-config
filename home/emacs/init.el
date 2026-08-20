;; XDG Directory
(defvar user-emacs-config-directory
  (expand-file-name "emacs" (or (getenv "XDG_CONFIG_HOME") "~/.config")))
(defvar user-emacs-data-directory
  (expand-file-name "emacs" (or (getenv "XDG_DATA_HOME") "~/.local/share")))
(defvar user-emacs-cache-directory
  (expand-file-name "emacs" (or (getenv "XDG_CACHE_HOME") "~/.cache")))

(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" user-emacs-cache-directory) t)))
(setq backup-directory-alist
      `((".*" . ,(expand-file-name "backup" user-emacs-cache-directory))))
(make-directory (expand-file-name "auto-save" user-emacs-cache-directory) t)
(make-directory (expand-file-name "backup" user-emacs-cache-directory) t)

(setq create-lockfiles nil)

;; package.el
(setq package-user-dir (expand-file-name "elpa" user-emacs-data-directory))

(require 'package)
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(setq package-enable-at-startup nil)
(package-initialize)

;; use-package
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(eval-when-compile
  (require 'use-package))
(require 'use-package-ensure)
(setq use-package-always-ensure t)

;; パッケージをインストールした後に自動的に挿入される設定をinit.elからcustom.elに移動させる。
;; https://qiita.com/javacommons/items/87bebffc4183a48cf070
(setq custom-file "custom.el")
(condition-case nil
  (load custom-file)
  (error nil))

;; Looks
(use-package emacs
  :init
  (tool-bar-mode -1)
  (scroll-bar-mode -1))

(use-package modus-themes
  :custom
  (modus-themes-bold-constructs t)
  (modus-themes-variable-pitch-ui t)
  (modus-themes-common-palette-overrides
    '((border-mode-line-active unspecified)
      (border-mode-line-inactive unspecified)
      (bg-mode-line-active blue)
       (fg-mode-line-active bg-main)))
    :init
  (load-theme 'modus-operandi t))

(use-package spacious-padding
  :custom
  (spacious-padding-widths
    '( :mode-line-width 5
       :tab-width 8
       :fringe-width 0
       :internal-border-width 30))
  :config
  (spacious-padding-mode 1))

;; FONT
(set-language-environment 'Japanese)
(prefer-coding-system 'utf-8)

(use-package fontaine
  :ensure t
  :custom
  (fontaine-presets
   '((regular
      :default-family "UDEV Gothic 35NF"
      :default-height 100
      :default-weight regular
      :fixed-pitch-family "UDEV Gothic 35NF"
      :variable-pitch-family "UDEV Gothic 35NF"
      :line-spacing 0.42
      :bold-weight bold
      :italic-slant italic
      :line-spacing 0.42
      :faces-alist ((tab-bar :inherit default)
                   (tab-bar-tab :inherit default)
                   (tab-bar-tab-inactive :inherit default)
                   (mode-line :inherit default)
                   (mode-line-inactive :inherit default)))))
  :config
  (set-fontset-font t 'unicode "Noto Emoji" nil 'prepend)
  (fontaine-set-preset 'regular)
  :hook
  (org-mode . (lambda ()
                (setq-local line-spacing 0.6)))
  (markdown-mode . (lambda ()
                     (setq-local line-spacing 0.6))))

(use-package emojify
  :hook (after-init . global-emojify-mode)
  :custom
  (emojify-display-style 'unicode)
  (emojify-emoji-styles '(unicode)))

;; Key binding
(use-package meow 
  :config
  (setopt meow-use-clipboard t)
  (defun meow-setup ()
    (meow-motion-overwrite-define-key
      '("j" . meow-next)
      '("k" . meow-prev)
      '("<escape>" . ignore))
    (meow-leader-define-key
      '("f" . find-file)
      '("b" . switch-to-buffer)
      '("k" . kill-buffer)
      '("w" . save-buffer)
      '("d" . meow-kill-whole-line))
    (meow-normal-define-key
      '("0" . meow-expand-0)
      '("9" . meow-expand-9)
      '("8" . meow-expand-8)
      '("7" . meow-expand-7)
      '("6" . meow-expand-6)
      '("5" . meow-expand-5)
      '("4" . meow-expand-4)
      '("3" . meow-expand-3)
      '("2" . meow-expand-2)
      '("1" . meow-expand-1)
      '("j" . meow-next)
      '("k" . meow-prev) 
      '("h " . meow-left)
      '("l" . meow-right)
      '("w" . meow-next-word)
      '("b" . meow-back-word)
      '("[" . meow-beginning-of-thing)
      '("]" . meow-end-of-thing)
      '("u" . meow-undo)
      '("U" . meow-undo-in-selection)
      '("v" . consult-line)
      '("x" . meow-delete)
      '("d" . meow-kill)
      '("p" . yank)
      '("r" . meow-replace)
      '("i" . meow-insert)
      '("o" . meow-block)))
  (meow-setup)
  (meow-global-mode +1))

;; LSP Settings
(use-package eglot
  :ensure nil
  :hook (
          (typescript-mode . eglot-ensure)
          (scad-mode . eglot-ensure)
          (markdown-mode . eglot-ensure))
  :config
  (add-to-list 'eglot-server-programs
    '(scad-mode . ("openscad-lsp" "--stdio")))
  (add-to-list 'eglot-server-programs
    '((typescript-mode typescript-tsx-mode) . ("typescript-language-server" "--stdio")))
  (add-to-list 'eglot-server-programs
    '(markdown-mode . ("marksman")))
  :custom
  (eglot-autoshutdown t)
  (eglot-confirm-server-initiated-edits nil))

(add-hook 'emacs-lisp-mode-hook
          (lambda ()
            (add-hook 'completion-at-point-functions
                     #'elisp-completion-at-point nil t)))
(add-hook 'org-mode-hook
          (lambda ()
            (add-hook 'completion-at-point-functions
                     #'pcomplete-completions-at-point nil t)))
(use-package cape
  :hook
  (org-mode . (lambda ()
                (add-to-list 'completion-at-point-functions
                            #'cape-dabbrev)
                (add-to-list 'completion-at-point-functions
                            #'cape-file))))

(use-package corfu
  :custom (
            (corfu-auto t)
            (corfu-auto-delay 1)
            (corfu-auto-prefix 1)
            (corfu-cycle t)
            (tab-always-indent 'complete))
  :bind ( nil
          :map corfu-map
          ("TAB" . corfu-insert)
          ("<tab>" . corfu-insert)
          ("RET" . nil)
          ("<return>" . nil))
  :init
  (global-corfu-mode +1))

(use-package nerd-icons-corfu
  :config
  (add-to-list 'corfu-margin-formatters #'nerd-icons-corfu-formatter))

(use-package eldoc-box
  :hook (eglot-managed-mode . eldoc-box-hover-at-point-mode)
  :custom
  (eldoc-box-only-multi-line nil)
  (eldoc-box-fringe-use-same-bg nil)
  (eldoc-box-max-pixel-height 200))

(use-package typescript-mode
  :mode "\\.tsx?\\'"
  :custom
  (typescript-indent-level 2))

(use-package scad-mode
  :mode "\\.scad\\'")

(use-package markdown-mode)

(use-package editorconfig
  :custom
  (editorconfig-mode 1))

(use-package package-lint
  :defer t)

(use-package treesit-auto
  :custom
  (treesit-auto-install 1)
  (global-treesit-auto-mode))

(use-package highlight-defined
  :hook (emacs-lisp-mode . highlight-defined-mode))

(use-package highlight-quoted
  :hook (emacs-lisp-mode . highlight-quoted-mode))

;; filer
(use-package dired
  :ensure nil  ; 組み込みパッケージなのでensureはnil
  :bind
  ("C-x C-d" . dired-here)
  :config
   (defun dired-here ()
    "Open dired in current directory."
    (interactive)
    (dired "."))
  (ffap-bindings)
  :hook
  (dired-mode . dired-hide-details-mode))

(use-package nerd-icons)
(use-package nerd-icons-dired
  :after (nerd-icons dired)
  :hook (dired-mode . nerd-icons-dired-mode))

(use-package popwin
  :config
  (popwin-mode 1)
  (push '("*Help*" :position right :width 40) popwin:special-display-config)
  (push '("*Messages*" :width 10) popwin:special-display-config)
  (push '("*Completions*" :width 10) popwin:special-display-config)
  (push '("*compilation*" :width 10) popwin:special-display-config))

;; complement
(use-package orderless
  :custom
  (completion-styles '(orderless)))

(use-package consult
  :custom
  (consult-project-root-function
    (lambda ()
      (when-let* ((project (project-current))
                   (root (car (project-roots project))))
        root))))

(use-package affe
  :custom
  (affe-highlight-function 'orderless-highlight-matches)
  (affe-regexp-function 'orderless-pattern-compiler)
  (affe-find-command "fd --color=never --full-path"))

(use-package vertico
  :custom
  (vertico-count 15)
  (vertico-cycle t)
  :init (vertico-mode))

(use-package vertico-posframe
  :ensure t
  :after modus-themes
  :custom
  (vertico-posframe-parameters
   '((left-fringe . 15)
     (right-fringe . 15)))
  (vertico-posframe-poshandler 'posframe-poshandler-frame-center)
  (vertico-posframe-border-width 1)
  (vertico-posframe-width 100)
  (vertico-posframe-height 22)
  :config
  (vertico-posframe-mode 1))
 
(use-package marginalia
  :after vertico
  :init (marginalia-mode)
  :hook (after-init . savehist-mode))

(use-package embark)

(use-package embark-consult
  :after(embark consult)
  :hook
  (embark-collect-mode . consult-preview-at-point-mode))

(use-package savehist
  :init (savehist-mode 1))

;; dashboard
(use-package dashboard
  :ensure t
  :config
  ;; 表示したいアイテムを設定
  (setq dashboard-items '((recents . 5)    ; 最近のファイル5件
                         (agenda . 5)))     ; アジェンダ5件
  (setq dashboard-show-shortcuts nil)       ; ショートカットを非表示
  (setq dashboard-center-content t)
  (dashboard-setup-startup-hook))

;; tab
(use-package tab-bar
  :custom
  (tab-bar-show t)
  (tab-bar-close-button-show nil)
  (tab-bar-new-button-show nil)
   :config
  (defun open-dashboard-in-new-tab ()
    (interactive)
    (tab-new)
    (dashboard-refresh-buffer))
  :bind
  ([remap tab-new] . open-dashboard-in-new-tab))

;; org-mode
(use-package org
  :ensure t
  :custom
  (org-directory "D:/orgDocs")
  (org-agenda-format-date "%Y-%m-%d %a")

  (org-hide-leading-stars t)
  (org-hide-emphasis-markers t)
  (org-fontify-whole-heading-line t)
  (org-startup-indented t)
  (org-startup-folded 'content)
  (org-indent-indentation-per-level 1)

  :init
  (defvar work-directory "~/do cs")
  (defvar journal-directory (expand-file-name "journal" work-directory))
  (defvar template-directory (expand-file-name "template" work-directory))
  :config
  (setq org-capture-templates
    `(("d" "Daily" entry
        (file+olp+datetree ,(lambda ()
                              (expand-file-name (format-time-string "%Y.org") journal-directory)))
        (file ,(expand-file-name "daily.org" template-directory))
        :tree-type month)))
  (setq org-cycle-separator-lines 2)
  (setq org-agenda-files (list journal-directory))
  :bind
  ("C-c c" . org-capture)
  ("C-c a" . org-agenda))

(use-package olivetti
  :hook
  (text-mode . olivetti-mode)
  (org-mode . olivetti-mode)
  (markdown-mode . olivetti-mode))
