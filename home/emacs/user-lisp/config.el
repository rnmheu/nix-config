;; -*- lexical-binding: t -*-

(require-theme 'modus-themes)
(setq modus-themes-bold-constructs t)
(setq modus-themes-variable-pitch-ui nil)

(setq modus-themes-variable-pitch-ui nil)
(setq modus-vivendi-deuteranopia-palette-overrides
      '(bg-inactive "#efefef"))
(setq modus-themes-common-palette-overrides
      '((bg-tab-bar bg-main)
        (border-mode-line-active bg-inactive)
        (border-mode-line-inactive bg-main)
        (bg-mode-line-active bg-inactive)
        (fg-mode-line-active fg-main)
        (bg-mode-line-inactive bg-inactive)
        (fg-mode-line-inactive fg-dim)
        (fringe bg-main)
        (fill-column-indicator bg-main)
        (fg-heading-1 fg-main)
        (fg-heading-2 fg-main)
        (fg-heading-3 fg-main)
        (fg-heading-4 fg-main)
        (fg-heading-5 fg-main)
        (prose-done fg-dim)
        (prose-todo fg-main)
        (bg-prose-block-contents unspecified)
        (bg-prose-block-delimiter unspecified)
   	(bg-fill-column-indicator bg-main)
   	(fg-fill-column-indicator bg-main)
   	(bg-indent-guide-face bg-main)
   	(fg-indent-guide-face bg-active)))
(custom-set-faces
 '(modus-themes-completion-selected ((t (:inherit bold :background "#eee"))) t))
(load-theme 'modus-operandi-deuteranopia t)

;; デフォルトフォント設定
(set-face-attribute 'default nil
                    :family "UDEV Gothic 35NF"
                    :weight 'regular
                    :height 100)
;; 固定幅フォント
(set-face-attribute 'fixed-pitch nil
                    :family "UDEV Gothic 35NF"
                    :weight 'regular)
;; 可変幅フォント
(set-face-attribute 'variable-pitch nil
                    :family "UDEV Gothic 35NF"
                    :weight 'regular)
;; 行間設定
(setq-default line-spacing 0.41)
;; ボールド・イタリック設定
(set-face-attribute 'bold nil :weight 'bold)
(set-face-attribute 'italic nil :slant 'italic)
;; モードライン設定（小さくする）
(set-face-attribute 'mode-line nil :height 0.9)
;; タブバー・タブライン設定
(set-face-attribute 'tab-bar nil
                    :height 0.9)
;; 日本語フォント設定 
(set-fontset-font t 'japanese-jisx0208 "UDEV Gothic 35NF" nil 'prepend)
(set-fontset-font t 'japanese-jisx0212 "UDEV Gothic 35NF" nil 'prepend)
(set-fontset-font t 'unicode "Noto Emoji" nil 'prepend)
;; モード固有の設定
(add-hook 'org-mode-hook
          (lambda ()
            (setq-local line-spacing 0.6)))
(add-hook 'markdown-mode-hook
          (lambda ()
            (setq-local line-spacing 0.6)))

(use-package tr-ime
  :if (eq system-type 'windows-nt)
  :config
  ;; IMEのフォント設定
  (setq tr-ime-font-face-name "UDEV Gothic 35NF")
  (setq tr-ime-font-size-on-default nil)
  (setq tr-ime-font-size-on-scale 1.0)
  (modify-all-frames-parameters '((ime-font . "UDEV Gothic 35NF-10")))
  (setq font-use-system-font nil)  	    
  (setq w32-use-w32-font-dialog nil)
  ;; tr-imeを有効化
  (tr-ime-advanced-install)
  (w32-ime-initialize)
  ;; IMEの初期状態 
  (setq w32-ime-buffer-switch-p nil)
  (setq default-input-method "W32-IME"))

;; モードラインにメジャーモードのアイコンを表示する関数
(defun my-mode-nerd-icon ()
  "現在のメジャーモードに対応するnerd-iconを返す"
  (let* ((mode major-mode)
  	 (icon (nerd-icons-icon-for-mode mode)))
    (if (symbolp icon)
  	;; アイコンが見つからない場合のデフォルト
  	(nerd-icons-octicon "nf-oct-file")
      icon)))
  ;; モードラインのフォーマットを変更
(setq-default mode-line-format
  	      '("%e"
  		mode-line-front-space
  		;; バッファ名
  		(:eval (propertize (my-mode-nerd-icon) 'face '(:height 0.9)))
		(:eval " | ")
  		(:eval (propertize "%b" 'face 'bold))
  		;; バッファ修正状態
  		(:eval (if (buffer-modified-p) "* " "  "))
    		(:eval (propertize 
			" " 'display 
			`((space :align-to (- (+ 2 right right-fringe right-margin),  (string-width " (%d,%d) "))))))
  		(:eval (format " (%d,%d) " (line-number-at-pos) (current-column)))))
(setq-default header-line-format mode-line-format)
(setq-default mode-line-format nil)

(use-package spacious-padding
  :custom
  (spacious-padding-widths
   '( :mode-line-width 0
      :tab-width 10
      :fringe-width 0
      :header-line-width 8
      :right-divider-width 10
      :internal-border-width 20))
  :config
  (spacious-padding-mode 1))

(defun my/org-settings ()
    (toggle-truncate-lines))
(add-hook 'org-mode-hook 'my/org-settings)

(unless standard-display-table
  (setq standard-display-table (make-display-table)))
(set-display-table-slot standard-display-table 'wrap ?\ )
(set-display-table-slot standard-display-table 0 ?\ )

(use-package meow
  :config
  (setopt meow-use-clipboard t)
  (defun meow-setup ()
    (meow-leader-define-key
     '("f" . find-file)
     '("b" . consult-buffer)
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
     '("J" . meow-next-expand)
     '("k" . meow-prev)
     '("K" . meow-prev-expand)
     '("h" . meow-left)
     '("H" . meow-left-expand)
     '("l" . meow-right)
     '("L" . meow-right-expand)
     '("w" . meow-next-word)
     '("b" . meow-back-word)
     '("u" . meow-undo)
     '("v" . consult-line)
     '("x" . meow-delete)
     '("d" . meow-kill)
     '("p" . yank)
     '("r" . meow-replace)
     '("i" . meow-insert)
     '("o" . meow-block)))
  (meow-setup)
  (meow-global-mode +1))

(define-key global-map (kbd "C-c /") 'comment-or-uncomment-region)

(global-unset-key (kbd "C-z"))

(with-eval-after-load "org"
  (define-key org-mode-map (kbd "M-<up>") 'org-metaup)
  (define-key org-mode-map (kbd "M-<down>") 'org-metadown)
  (define-key org-mode-map (kbd "M-<left>") 'org-metaleft)
  (define-key org-mode-map (kbd "M-<right>") 'org-metaright)
  
  (define-key org-mode-map (kbd "M-S-<up>") 'org-shiftmetaup)
  (define-key org-mode-map (kbd "M-S-<down>") 'org-shiftmetadown)
  (define-key org-mode-map (kbd "M-S-<left>") 'org-shiftmetaleft)
  (define-key org-mode-map (kbd "M-S-<right>") 'org-shiftmetaright)

  ;; 展開レベルを切り替えるキーバインド
  (define-key org-mode-map (kbd "C-c 1") (lambda () (interactive) (org-content 1)))
  (define-key org-mode-map (kbd "C-c 2") (lambda () (interactive) (org-content 2)))
  (define-key org-mode-map (kbd "C-c 3") (lambda () (interactive) (org-content 3)))
  (define-key org-mode-map (kbd "C-c 0") 'org-overview)  ;; 全て折りたたむ
  (define-key org-mode-map (kbd "C-c a") 'org-show-all))  ;; 全て展開

(use-package cape
  :config
  (setq cape-dabbrev-check-other-buffers nil)
  :hook
  (prog-mode . (lambda ()
                 (add-to-list 'completion-at-point-functions
                             #'cape-dabbrev)
                 (add-to-list 'completion-at-point-functions
                             #'cape-file)))
  (org-mode . (lambda ()
                (remove-hook 'completion-at-point-functions
                             #'cape-dabbrev)))
  (text-mode . (lambda ()
                 (remove-hook 'completion-at-point-functions
                              #'cape-dabbrev))))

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

(use-package tempel
  :bind (("M--" . tempel-complete)
          ("M-=" . tempel-insert)
          (:map tempel-map
               ("M-l" . tempel-next)
               ("M-h" . tempel-previous)))
  :config
  (defun tempel-setup-capf ()
        (setq-local completion-at-point-functions
                (cons #'tempel-expand
                  completion-at-point-functions)))
  :hook
  ((conf-mode prog-mode text-mode) . tempel-setup-capf))

(use-package tempel-collection)

(use-package smartparens
  :ensure smartparens  ;; install the package
  :hook (prog-mode text-mode markdown-mode) ;; add `smartparens-mode` to these hooks
  :config
  ;; load default config
  (require 'smartparens-config))

(use-package eshell 
    :bind (("C-c e" . eshell))
    :config
    (setq eshell-history-size 10000
  	eshell-hist-ignoredups t))
  (add-to-list 'display-buffer-alist
             '("\\*eshell\\*"
               (display-buffer-at-bottom)
               (window-height . 15)))

(defun my/project-eshell ()
  "プロジェクトルートでeshellを開く"
  (interactive)
  (let ((default-directory (project-root (project-current))))
    (eshell t)))

(global-set-key (kbd "C-x p e") 'my/project-eshell)

(require 'project)

(use-package treemacs
  :custom
  (treemacs-width 20)
  (treemacs-is-never-other-window t)
  (treemacs-text-scale -1)
  (treemacs-persist-file (expand-file-name "treemacs-persist" user-emacs-cache-directory))
  (treemacs-last-error-persist-file (expand-file-name "treemacs-persist-at-last-error"))
  :config
  (treemacs-project-follow-mode t))

(use-package treemacs-nerd-icons
  :after (nerd-icons treemacs)
  :config
  (treemacs-load-theme "nerd-icons"))

(tab-bar-mode 1)
(setq tab-bar-new-tab-choice "*scratch*")
(setq tab-bar-show 1) 

;; レイアウト関数
(defun my/coding-layout ()
  "左にTreemacs、右上にコード、右下にeshell"
  (interactive)
  (delete-other-windows)
  (when (require 'treemacs nil t)
    (treemacs))
  (other-window 1)
  (eshell))

(defun my/document-layout ()
  "ドキュメント用2ペインレイアウト"
  (delete-other-windows)
  (split-window-horizontally))

;; レイアウト適用コマンド
(defun my/apply-layout ()
  "プロジェクトタイプに基づいてレイアウトを適用"
  (interactive)
  (let ((type (completing-read "Layout type: " 
                              '("coding" "document") 
                              nil t)))
    (pcase type
      ("coding" (my/coding-layout))
      ("document" (my/document-layout)))
    ;; タブ名にタイプを反映
    (when (bound-and-true-p tab-bar-mode)
      (let ((project-name (if (project-current)
                             (file-name-nondirectory 
                              (directory-file-name 
                               (project-root (project-current))))
                           "no-project")))
        (tab-bar-rename-tab 
         (format "%s [%s]" project-name type))))))

(global-set-key (kbd "C-c l") 'my/apply-layout)

(with-eval-after-load 'tramp
      (setq tramp-shell-prompt-pattern
    	  "\\(?:^\\|\r\\)[^]#$%>\n]*#?[]#$%>].* *\\(^[\\[[0-9;]*[a-zA-Z] *\\)*"))
(setq tramp-default-method "sshx")

(use-package editorconfig
  :custom
  (editorconfig-mode 1))



(use-package eglot
  :ensure nil
  :hook (
         (typescript-mode . eglot-ensure)
         (scad-mode . eglot-ensure)
         (markdown-mode . eglot-ensure))
  :config
  ;; for Deno and Node Project
  ;; https://github.com/joaotavora/eglot/discussions/999
  (defun deno-project-p ()
    "Predicate for determining if the open project is a Deno one."
    (when-let ((project (project-current))
                (root (project-root project)))
      (file-exists-p (expand-file-name "deno.json" root))))
  (eval-and-compile
    (defclass eglot-deno (eglot-lsp-server)
	()
      :documentation "A custom class for deno lsp."))
  (cl-defmethod eglot-initialization-options ((server eglot-deno))
    "Passes through required deno initialization options"
    (list :enable t
          :lint t))

  (defun es-server-program (_)
    "Decide which server to use for ECMA Script based on project characteristics."
    (if (deno-project-p)
      '(eglot-deno "deno" "lsp")
      '("typescript-language-server" "--stdio")))

  (add-to-list 'eglot-server-programs
    '(scad-mode . ("openscad-lsp" "--stdio")))
  (add-to-list 'eglot-server-programs
    '((js-mode typescript-mode) . es-server-program))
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

(with-eval-after-load "tramp"
  (add-to-list 'tramp-remote-path "/run/current-system/sw/bin/deno")
  (add-to-list 'tramp-remote-path "/run/current-system/sw/bin/typescript-language-server"))

(use-package typescript-mode
  :mode "\\.tsx?\\'"
  :custom
  (typescript-indent-level 2))

(use-package scad-mode
  :mode "\\.scad\\'")

(use-package markdown-mode)

(use-package magit
  :bind
  ("C-x g" . magit-status)
  :custom
  (magit-display-buffer-function #'magit-display-buffer-same-window-except-diff-v1))

(use-package dired
  :ensure nil
  :bind
  ("C-x C-d" . dired-here)
  :config
  (setq dired-kill-when-opening-new-dired-buffer t)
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

(use-package wgrep)

(use-package vertico
  :custom
  (vertico-count 15)
  (vertico-cycle t)
  :init (vertico-mode))

(use-package vertico-posframe
  :custom
  (vertico-posframe-parameters '((left-fringe . 15)				
				 (right-fringe . 15)))			
  (vertico-posframe-poshandler 'posframe-poshandler-frame-center)
  (vertico-posframe-border-width 1)		
  (vertico-posframe-width 100)			
  (vertico-posframe-height 22)			
   :config
   (vertico-posframe-mode 1))

(use-package orderless
   :custom
   (completion-styles '(orderless)))

(use-package consult
 :custom
 (consult-ripgrep-args
  "rg --null --line-buffered --color=never --max-columns=1000 --path-separator /
  --smart-case --no-heading --line-number
  --hidden --glob !.git/")
 :bind
 ("C-c g" . consult-ripgrep)
 ("C-x b" . consult-buffer)
 :config
 (define-key project-prefix-map "p" #'consult-project-buffer)
 (define-key project-prefix-map "g" #'consult-ripgrep))

(use-package savehist
  :custom
  (savehist-file (expand-file-name "history" user-emacs-data-directory))
  :init
  (savehist-mode 1))

(use-package desktop
  :ensure nil
  :init
  (defvar desktop-dirname (expand-file-name "desktop" user-emacs-data-directory))
  (unless (file-exists-p desktop-dirname)
    (make-directory desktop-dirname t))
  :custom
  (desktop-save t)
  (desktop-restore-frames t)
  (desktop-path (list desktop-dirname))
  :config
  (desktop-save-mode 1))

(use-package recentf
  :ensure nil
  :custom
  (recentf-save-file (expand-file-name "recentf" user-emacs-cache-directory))
  :config
  (recentf-mode 1)
  ;; 起動時、最後に開いていたファイルを開く 
  (add-hook 'after-init-hook
            (lambda ()
              (when (and recentf-list (file-exists-p (car recentf-list)))
                (find-file (car recentf-list))))))

(setq custom-file "custom.el")
(condition-case nil
    (load custom-file)
    (error nil))

(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" user-emacs-cache-directory) t)))
(setq backup-directory-alist
      `((".*" . ,(expand-file-name "backup" user-emacs-cache-directory))))
(setq auto-save-list-file-prefix
      (expand-file-name "auto-save-list/.saves-" user-emacs-cache-directory))

(setq bookmark-default-file (expand-file-name "bookmarks" user-emacs-data-directory))
(setq project-list-file (expand-file-name "projects" user-emacs-data-directory))

(make-directory (expand-file-name "auto-save" user-emacs-cache-directory) t)
(make-directory (expand-file-name "backup" user-emacs-cache-directory) t)
(make-directory (file-name-directory auto-save-list-file-prefix) t)

(setq create-lockfiles nil)

(provide 'config)
