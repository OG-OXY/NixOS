;;; emacs.d/init.el -*- lexical-binding: t; -*-
(setq use-package-always-ensure nil
      org-directory (file-truename "~/Documents/ORG/")
      org-roam-directory org-directory)
(require 'use-package)
(require 'no-littering)
(require 'nerd-icons)
(require 'my-which-key)
(require 'my-persp)
(require 'my-consult)
(require 'my-autoload)
(require 'my-file-map)
(require 'my-notes-map)
(require 'my-buffer-map)

(setq custom-file (no-littering-expand-etc-file-name "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))
(no-littering-theme-backups)

;; Basic UI cleanup & startup tweaks
(global-display-line-numbers-mode 1)
(recentf-mode 1)
(run-at-time nil (* 2 60) 'recentf-save-list)

;; Load Theme & Modeline
(load-theme 'doom-one t)
(doom-modeline-mode 1)

;; --- 2. Clean Vanilla Dashboard Setup ---
(use-package dashboard
  :demand t
  :after nerd-icons
  :custom
  (dashboard-icon-type 'nerd-icons)
  (dashboard-display-icons-p t)
  (dashboard-set-heading-icons t)
  (dashboard-set-file-icons t)
  (dashboard-set-navigator-icons t)
  (dashboard-banner-logo-title "E M A C S")
  (dashboard-startup-banner
   (expand-file-name "banners/bcc.txt" no-littering-etc-directory))
  (dashboard-page-separator "\n\n")
  (dashboard-center-content t)         ;; Centers the layout nicely
  (dashboard-items '((recents   . 5)
                     (bookmarks . 5)
                     (projects  . 5)
                     (agenda    . 5)))
  (dashboard-show-shortcuts t)
  (dashboard-startupify-list '(dashboard-insert-banner
                               dashboard-insert-banner-title
                               dashboard-insert-newline
                               dashboard-insert-navigator
                               dashboard-insert-newline
                               dashboard-insert-items
                               dashboard-insert-newline
                               dashboard-insert-init-info
                               dashboard-insert-footer))
  :config
  (dashboard-setup-startup-hook))

(if (daemonp)
    (add-hook 'server-after-make-frame-hook
              (lambda ()
                (when (string= (buffer-name) "*scratch*")
                  (dashboard-open))))
  (setq initial-buffer-choice #'dashboard-open))

;; Helix-Mode
(use-package helix
  :demand t
  :hook ((helix-normal-mode . (lambda () (setq display-line-numbers 'relative)))
         (helix-normal-mode . (lambda () (setq cursor-type 'box)))
         (helix-insert-mode . (lambda () (setq cursor-type 'bar)))
         (helix-insert-mode . (lambda () (setq display-line-numbers t))))
  :config
  (helix-mode))

(with-eval-after-load 'dired
  (helix-define-key 'normal "h" #'dired-up-directory 'dired-mode)
  (helix-define-key 'normal "l" #'dired-find-file 'dired-mode))

(use-package projectile
  :demand t
  :config
  (setq projectile-known-projects-file "~/.cache/emacs/projectile/projectile.eld"
        projectile-cache-file "~/.cache/emacs/projectile/projectile.cache"))
                                        ;
;; --- 2. Completion (Vertico / Corfu / Orderless) ---
(use-package vertico
  :demand t
  :init (vertico-mode 1))

(use-package marginalia
  :demand t
  :init (marginalia-mode 1))

(use-package orderless
  :demand t
  :custom
  (completion-styles '(orderless basic))
  (completion-category-defaults nil)
  (completion-category-overrides '((file (styles partial-completion)))))

(use-package corfu
  :demand t
  :init
  (global-corfu-mode 1)
  :custom
  (corfu-auto t)
  (corfu-quit-no-match t))

(use-package org
  :demand t
  :config
  (setq org-agenda-files (list
        (expand-file-name "inbox.org" org-directory)
        (expand-file-name "todo.org" org-directory)
        (expand-file-name "daily" org-directory)
        (expand-file-name "journal" org-directory))
        +org-capture-journal-file
        (expand-file-name "journal/journal.org" org-directory)
        org-src-fontify-natively t
        org-src-tab-acts-natively t
        org-src-preserve-indentation t
        org-cycle-hide-drawer-startup t
        org-hide-leading-stars t
        org-hide-emphasis-markers t
        org-pretty-entities t
        org-startup-indented t
        org-startup-folded 'content
        org-element-use-cache t
        font-lock-maximum-decoration t
        org-ellipsis " ▾"
        org-return-follows-link t
        org-startup-with-inline-images t
        image-use-external-converter t
        image-converter 'chafa
        browse-url-browser-function 'browse-url-xdg-open
        org-tag-alist '(("nixos" . ?n)
                        ("fish" . ?s)
                        ("nushell" . ?u)
                        ("emacs" . ?e)
                        ("org" . ?o)
                        ("helix" . ?h)
                        ("functions" . ?f)
                        ("scripts" . ?b)
                        ("debug" . ?d))))

(use-package org-modern
  :demand t
  :after org
  :hook (org-mode . org-modern-mode)
  :config
  (setq org-modern-table t
        org-modern-block t
        org-modern-todo t
        org-modern-tag t
        org-modern-star 'fold
        org-modern-fold-stars '(("◉" . "○") ;;●○
                                ("◉" . "○") ;;◆◇
                                ("◉" . "○") ;;■□
                                ("◉" . "○") ;;▸▾
                                ("◉" . "○")
                                ("◉" . "○"))
        org-modern-list '((?- . "•") ;; 
                          (?+ . "➤")
                          (?* . "✸"))))

(use-package org-appear
  :demand t
  :after org
  :hook (org-mode . org-appear-mode)
  :config
  (setq org-appear-auto-emphasis t
        org-appear-autolinks t
        org-appear-autosubmarkers t))

(use-package org-roam
  :demand t
  :init
  (require 'sqlite3)
  (setq org-roam-v2-ack t
        org-roam-database-connector 'sqlite3
        org-roam-dailies-directory "daily/")
  :bind (("C-c n l" . org-roam-buffer-toggle)
         ("C-c n f" . org-roam-node-find)
         ("C-c n i" . org-roam-node-insert))
  :config
  (org-roam-setup)
  (org-roam-db-autosync-mode 1))  

(use-package org-journal
  :demand t
  :init
  (setq org-journal-dir (expand-file-name "journal" org-directory)
        org-journal-file-format "%Y-%m-%d.org"
        org-journal-date-format "%A, %m/%d/%Y"))

;; --- 5. Pandoc & Markdown Integration ---
(use-package pandoc-mode
  :defer t
  :hook ((markdown-mode org-mode) . (lambda ()
                                      (if (fboundp 'turn-on-pandoc)
                                          (turn-on-pandoc)
                                        (pandoc-mode 1)))))

;; --- 6. Additional Tools (Magit, Majutsu, Image-Roll) ---
(use-package magit
  :bind ("C-x g" . magit-status))

(use-package majutsu
  :after magit)

(use-package image-roll
  :hook (image-mode . image-roll-mode))

(use-package helpful
  :demand t
  :bind
  ([remap describe-function] . helpful-callable)
  ([remap describe-variable] . helpful-variable)
  ([remap describe-key]      . helpful-key)
  ([remap describe-command]  . helpful-command)
  ([remap describe-symbol]   . helpful-symbol))

;; --- 7. GUI-Only Specific Configurations ---
(when (display-graphic-p)
  (custom-set-faces
   '(org-level-1 ((t (:inherit outline-1 :height 1.35 :weight bold))))
   '(org-level-2 ((t (:inherit outline-2 :height 1.2 :weight bold))))
   '(org-level-3 ((t (:inherit outline-3 :height 1.1 :weight bold))))
   '(org-level-4 ((t (:inherit outline-4 :height 1.05 :weight bold))))))

(unless (display-graphic-p)
  (setq tooltip-use-echo-area t))

;; org-journal-dir (expand-file-name "journal" org-directory)
;; (org-roam-directory (file-truename (expand-file-name "roam" org-directory)))
;; (unless (file-exists-p org-roam-directory)
;;   (make-directory org-roam-directory t))
;; (unless (file-exists-p (file-name-directory org-roam-db-location))
;;   (make-directory (file-name-directory org-roam-db-location) t))
