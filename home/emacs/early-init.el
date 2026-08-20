;;; early-init.el --- My Emacs configuration -*- lexical-binding: t; -*-

;; ネイティブコンパイル設定
(when (fboundp 'native-comp-available-p)
  ;; 非同期ネイティブコンパイルを有効化
  (setq native-comp-jit-compilation t)
  ;; コンパイル中の警告やエラーの表示を抑制
  (setq native-comp-async-report-warnings-errors 'silent)
  ;; コンパイル最適化レベル (0-3)
  ;; 2は速度と互換性のバランスが良い
  (setq native-comp-speed 3)
  ;; コンパイル並列ジョブ数（CPUコア数に応じて調整）
  (setq native-comp-async-jobs-number 4)
  ;; ネイティブコンパイル済みファイルのディレクトリ
  ;; デフォルトでは ~/.emacs.d/eln-cache/
  (setq native-comp-eln-load-path '("~/.config/emacs/eln-cache/"))
)

;; -------------------------------------
;; UI
;; -------------------------------------
(setq default-frame-alist
      '((menu-bar-lines . 0)
        (tool-bar-lines . 0)
        (vertical-scroll-bars)))

;; -------------------------------------
;; Language
;; -------------------------------------
(set-language-environment 'Japanese)
(prefer-coding-system 'utf-8-unix) 
(setq-default buffer-file-coding-system 'utf-8-unix)

;; -------------------------------------
;; Locale
;; -------------------------------------
(setq system-messages-locale "C")
(setq system-time-locale "C")
(set-locale-environment "C")

;; -------------------------------------
;; Directory
;; -------------------------------------
(setq user-emacs-directory "~/.config/emacs/")
(defvar user-emacs-data-directory
  (expand-file-name "emacs" (or (getenv "XDG_DATA_HOME") "~/.local/share")))
(defvar user-emacs-cache-directory
  (expand-file-name "emacs" (or (getenv "XDG_CACHE_HOME") "~/.cache")))

;; -------------------------------------
;; Package management
;; -------------------------------------
(require 'package)
(setq package-user-dir (expand-file-name "elpa" user-emacs-data-directory))
(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/") t)

(setq package-enable-at-startup nil)
(package-initialize)
 
(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(eval-when-compile
  (require 'use-package))
(require 'use-package-ensure)
(setq use-package-always-ensure t)

(unless (package-installed-p 'quelpa)
  (with-temp-buffer
    (url-insert-file-contents "https://raw.githubusercontent.com/quelpa/quelpa/master/quelpa.el")
    (eval-buffer)
    (quelpa-self-upgrade))) 

