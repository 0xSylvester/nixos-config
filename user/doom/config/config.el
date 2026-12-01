;; user-name + email
(setq user-full-name "sylvester"
      user-mail-address "mhxxx2005@gmail.com")

(setq doom-font (font-spec :family "Inconsolata" :size 18))
(setq doom-symbol-font (font-spec :family "Inconsolata Nerd Font Propo"))
(setq doom-emoji-font (font-spec :family "Inconsolata Nerd Font Propo"))

(setq doom-theme 'doom-gruvbox)

(setq doom-modeline-height 30)

;; Set icons
(after! nerd-icons
  (setq doom-modeline-major-mode-icon t))

(map! :leader
      :prefix ("t")
      :desc "Toggle Modeline" "M" #'hide-mode-line-mode)

(setq display-line-numbers-type 'relative)
;;
;;(defun config/line-number-setup ()
;;  (setq display-line-numbers-type t)
;;  (display-line-numbers-mode))

(dolist (mode '(org-mode-hook
                term-mode-hook
                shell-mode-hook
                treemacs-mode-hook
                eshell-mode-hook
                typst-ts-mode-hook))
  (add-hook mode (lambda () (display-line-numbers-mode 0))))

;;(add-hook 'prog-mode-hook #'config/line-number-setup)

;; Disable the highlight for current line
(add-hook 'text-mode-hook (lambda () (hl-line-mode -1)))

(use-package! rainbow-delimiters
  :hook (prog-mode-hook . rainbow-delimiters-mode))
(show-paren-mode t)

(use-package! focus
  :config
  (map! :leader
        :prefix ("t")
        :desc "Toggle Dim" "D" #'focus-mode))

(add-hook 'term-mode-hook 'evil-emacs-state)

;; set the default dir for org files
(setq org-directory "~/Documents/org/")
(setq org-attach-dir "~/Documents/org/.attach")
(setq org-attach-id-dir "~/Documents/org/.attach")
(setq org-id-locations-file "~/Documents/org/.orgids")
(setq org-archive-location "~/Documents/org/archive/%s_archive::") ;; org archive dir

;; Make the content unfolded when open the file
(setq org-startup-folded 'content)

(custom-set-faces!
  `(outline-1 :height 1.3 :foreground ,(nth 1 (nth 14 doom-themes--colors)))
  `(outline-2 :height 1.25 :foreground ,(nth 1 (nth 15 doom-themes--colors)))
  `(outline-3 :height 1.2 :foreground ,(nth 1 (nth 19 doom-themes--colors)))
  `(outline-4 :height 1.1 :foreground ,(nth 1 (nth 23 doom-themes--colors)))
  `(outline-5 :height 1.1 :foreground ,(nth 1 (nth 24 doom-themes--colors)))
  `(outline-6 :height 1.1 :foreground ,(nth 1 (nth 16 doom-themes--colors)))
  `(outline-7 :height 1.05 :foreground ,(nth 1 (nth 18 doom-themes--colors)))
  `(outline-8 :height 1.05 :foreground ,(nth 1 (nth 11 doom-themes--colors))))

(defun config/org-mode-init ()
  (setq olivetti-body-width 120)
  (olivetti-mode))

(add-hook 'org-mode-hook #'config/org-mode-init)

(use-package! org-auto-tangle
  :defer t
  :hook (org-mode . org-auto-tangle-mode)
  :config
  (setq org-auto-tangle-default t))

(use-package! org-modern
  :hook (org-mode . org-modern-mode)
  :config
  (setq
   ;; Edit settings
   org-catch-invisible-edits 'show-and-error
   org-special-ctrl-a/e t
   org-insert-heading-respect-content t
   ;; Appearance
   org-modern-radio-target    '("❰" t "❱")
   org-modern-internal-target '("↪ " t "")
   org-modern-table nil
   org-modern-todo nil
   org-modern-tag nil
   org-modern-timestamp nil
   org-modern-statistics nil
   org-modern-progress nil
   org-modern-priority nil
   org-modern-horizontal-rule "──────────"
   org-modern-hide-stars "·"
   org-modern-star ["⁖"]
   org-modern-keyword "‣"
   org-modern-list '((43 . "•")
                     (45 . "–")
                     (42 . "↪"))
   org-hide-emphasis-markers t
   org-pretty-entities t
   org-agenda-tags-column 0)
  (global-org-modern-mode))

(after! org-capture 
  (setq org-capture-templates
        '(("t" "Personal todo" entry 
           (file+headline +org-capture-todo-file "Inbox")
           "* TODO [ ] %?\n%i\n%a\n"
           :prepend t :kill-buffer t :empty-lines-after 1 )
          
          ("n" "Personal notes" entry
           (file+headline +org-capture-notes-file "Inbox")
           "* %?\n%t%a"
           :prepend t :kill-buffer t :empty-lines-after 1 )
          
          ("p" "Templates for projects")
          ("pt" "Project todo" entry 
           (file+headline +org-capture-project-todo-file "Inbox")
           "* TODO [ ] %?\n%i\n%a\n"
           :prepend t :kill-buffer t :empty-lines-after 1 )
          
          ("pn" "Project notes" entry
           (file+headline +org-capture-project-notes-file "Inbox")
           "* %?\n%t%a"
           :prepend t :kill-buffer t :empty-lines-after 1 )
          
          ("pc" "Project Changelog" entry
           (file+headline +org-capture-project-changelog-file "Inbox")
           "* %U %?\n%i\n%a"
           :prepend t :kill-buffer t :empty-lines-after 1 ))))

(use-package! svg-tag-mode)

(add-hook! 'org-mode-hook 'svg-tag-mode)

(use-package! all-the-icons)

(defun config/agenda-init ()
    (olivetti-mode))

(defun config/update-agenda-files-from-roam ()
  "Add all roam files with a TODO state to org-agenda-files."
  (interactive)
  (setq org-agenda-files
        (append '("/home/sylvester/Documents/org/Agenda/agenda.org"
                  "/home/sylvester/Documents/org/Agenda/personal.org"
                  "/home/sylvester/Documents/org/Agenda/college.org"
                  "/home/sylvester/Documents/org/Agenda/dragonware.org"
                  "/home/sylvester/Documents/org/Agenda/computer.org")
                (directory-files-recursively "~/Documents/org/roam" "\\.org$"))))

(after! org-roam
  (config/update-agenda-files-from-roam))

(after! org-agenda
  (setq org-agenda-span 1
        org-agenda-start-day "+0d")
  
  (setq org-agenda-current-span "")
  (setq org-agenda-time-grid '((dialy) () "" ""))
  (setq org-agenda-hide-tags-regexp ".*")
  
  (custom-set-faces!
    '(org-agenda-date :inherit outline-1 :height 1.15)
    '(org-agenda-date-today :inherit diary :height 1.15)
    '(org-agenda-date-weekend :inherit outline-2 :height 1.15)
    '(org-agenda-date-weekend-today :inherit outline-4 :height 1.15)
    '(org-super-agenda-header  :box (:line-width 2 :color "black " :style pressed-button )  :weight bold :height 1.3))

  (setq org-agenda-prefix-format
        '((agenda . "  %?-2i %t ")
          (todo . " %i %-12:c ")
          (tags . " %i %-12:c ")
          (search . " %i %-12:c ")))

  (setq org-agenda-category-icon-alist
        `(("personal" ,(list (all-the-icons-faicon "user" :v-adjust 0.005)) nil nil :ascent center)
          ("college" ,(list (all-the-icons-faicon "graduation-cap" :v-adjust 0.005)) nil nil :ascent center)
          ("dragonware" ,(list (all-the-icons-wicon "cloud" :v-adjust 0.005)) nil nil :ascent center)
          ("computer" ,(list (all-the-icons-faicon "code" :v-adjust 0.005)) nil nil :ascent center)
          ("agenda" ,(list (all-the-icons-faicon "calendar" :v-adjust 0.005)) nil nil :ascent center))))


(use-package! org-super-agenda
  :after org-agenda
  :config
  ;; This prevents super-agenda headers from having a different keymap than the rest of the buffer
  (setq org-super-agenda-header-map (make-sparse-keymap))
  
  (setq org-super-agenda-groups
        '((:name " Overdue "
           :deadline past
           :face 'error
           :order 1)
          
          (:name " DeadLine "
           :deadline future
           :order 2)

          (:name "College "
           :and (:file-path "college" :not (:tag "event"))
           :order 4)

          (:name "Dragonware "
           :and (:file-path "dragonware" :not (:tag "event"))
           :order 5)

          (:name "Computer "
           :and (:file-path "computer" :not (:tag "event"))
           :order 6)

          (:name " Today "
           :scheduled today
           :order 3)))
  
  (org-super-agenda-mode 1))

       
(add-hook! 'org-agenda-mode-hook 'config/agenda-init)

(after! org-roam
  (setq org-roam-directory (file-truename "~/Documents/org/roam"))
  (setq org-roam-db-autosync-mode t)

  ;; Making the node list look clean
  (setq org-roam-node-display-template "${title:60}  ️${tags:*}")
  
  (setq org-roam-capture-templates
        '(("d" "Default (General)" plain 
           "* %^{topic}\n\n%?"
           :target (file+head
                    "general/%<%Y%m%d%H%M%S>-${slug}.org" 
                    "#+title: ${title}\n#+filetags: :draft:\n#+date: %U")
           :unnarrowed t :empty-lines-before 1)
          
          ("c" "College" plain 
           "* Course: %^{Course}\n* Lecture: %^{Lecture}\n\n* %?"
           :target (file+head
                    "college/%<%Y%m%d%H%M%S>-${slug}.org" 
                    "#+title: ${title}\n#+filetags: :college:lecture:\n#+date:%U\n#+category: college")
           :unnarrowed t :empty-lines-before 1)
          
          ("p" "Programming/Dev" plain 
           "* %^{topic}\n* Logic & Implementation\n#+begin_src %^{language}\n\n#+end_src"
           :target (file+head
                    "coding/%<%Y%m%d%H%M%S>-${slug}.org" 
                    "#+title: ${title}\n#+filetags: :dev:concept:\n#+date: %U\n#+category: computer")
           :unnarrowed t :empty-lines-before 1)))
  
  (use-package! consult-org-roam
    :init
    (consult-org-roam-mode 1)
    :config
    (setq consult-org-roam-grep-func #'consult-ripgrep)
    (setq consult-org-roam-buffer-narrow-key ?r)
    ;; Keybindings using Doom's 'map!' macro for consistency
    (map! :leader
          :prefix ("n" . "notes") ;; Access via 'SPC n'
          "f" #'consult-org-roam-file-find
          "b" #'consult-org-roam-backlinks
          "s" #'consult-org-roam-search
          "r" #'org-roam-node-insert
          "c" #'org-roam-capture)))

(map! :leader
      (:prefix ("n" . "notes")
       (:prefix ("d" . "dailies")
        :desc "Today's Note" "t" #'org-roam-dailies-goto-today
        :desc "Capture to Daily" "c" #'org-roam-dailies-capture-today)))

(use-package! org-roam-ui
  :after org-roam
  :config
  (setq org-roam-ui-sync-theme t       ; Matches your Emacs colors
        org-roam-ui-follow t           ; Graph focuses on the note you are writing
        org-roam-ui-update-on-save t   ; Live updates
        org-roam-ui-open-on-start nil)) ; Don't open browser until you ask

(use-package! org-download
  :config
  (setq org-download-method 'attach
        org-download-display-inline-images t
        org-download-heading-lvl nil
        org-download-timestamp "%Y%m%d-%H%M%S_"
        
        ;; Centralized hidden folder for all your college/coding images
        org-download-image-dir "~/Documents/org/roam/.attachments")

  (setq org-download-screenshot-method "niri msg action screenshot-screen --path %s")

  ;;(org-download-enable-dev-bindings)

  (setq org-download-image-html-width 500
        org-download-image-latex-width 0.8
        org-download-annotate-function (lambda (_link) ""))) ; Removes the annoying timestamp text above images

(defun config/presentation-start ()
  (setq text-scale-mode-amount 3)
  (setq olivetti-body-width 60)
  (read-only-mode)
  (openwith-mode 0 )
  (text-scale-mode 1))


(defun config/presentation-end ()
  (setq olivetti-body-width 120)
  (setq header-line-format nil)
  (read-only-mode)
  (openwith-mode 1 )
  (text-scale-mode 0))

(use-package! org-tree-slide
  :hook ((org-tree-slide-play . config/presentation-start)
         (org-tree-slide-stop . config/presentation-end))
  :custom
  (org-image-actual-width nil))





(setq projectile-enable-caching nil)

(use-package! nerd-icons-dired
  :hook
  (dired-mode . nerd-icons-dired-mode))

(require 'dired-x)
(setq dired-omit-files 
        (concat dired-omit-files "\\|^\\..*"))

(with-eval-after-load 'dired
  (require 'dired-x)
  (setq dired-guess-shell-alist-user
        '(("\\.mp4\\'" "mpv")
          ("\\.mkv\\'" "mpv")
          ("\\.png\\'" "imv")
          ("\\.jpg\\'" "imv")
          ("\\.jpeg\\'" "imv"))))

(use-package nerd-icons-completion
  :after marginalia
  :config
  (nerd-icons-completion-mode)
  (add-hook 'marginalia-mode-hook #'nerd-icons-completion-marginalia-setup))

(use-package! nerd-icons-ibuffer
  :ensure t
  :hook (ibuffer-mode . nerd-icons-ibuffer-mode))

(setq ibuffer-saved-filter-groups
      '(("default"
         ("Programming"   (predicate . (derived-mode-p 'prog-mode)))
         ("Org"           (mode . org-mode))
         ("Dired"         (mode . dired-mode))
         ("Magit"         (name . "^magit")))))

;; Exclude some buffers
(setq ibuffer-never-show-predicates
      '(;; System buffers
        "^\\*Messages\\*$"
        "^\\*scratch\\*$"
        "^\\*Completions\\*$"
        "^\\*Help\\*$"
        "^\\*Apropos\\*$"
        "^\\*info\\*$"
        "^\\*Async-native-compile-log\\*$"
        "^\\*Native-compile-log\\*$"

        ;; LSP Buffers
        "^\\*lsp-log\\*$"
        "^\\*clojure-lsp\\*$"
        "^\\*clojure-lsp::stderr\\*$"
        "^\\*ts-ls\\*$"
        "^\\*ts-ls::stderr\\*$"))

(setq ibuffer-formats
      '((mark " " (name 60 -1 :left))))

(use-package! awqat
  :commands (awqat-display-prayer-time-mode
             awqat-times-for-day)
  :config
  (setq calendar-latitude 32.377533
        calendar-longitude 15.092017
        awqat-mode-line-format " ${prayer} (${hours}h${minutes}m) "
        awqat-prayer-safety-offsets '(1.0 -1.0 4.0 0.0 4.0 1.0))
  (awqat-set-preset-umm-al-qura))

(use-package! olivetti
  :defer t
  :config
  (setq olivetti-style t))

(map! :leader
      :prefix "t"
      :desc "Toggle center content" "O" #'olivetti-mode)

(use-package! emms
  :bind
  (("<AudioPlay>" . emms-start)
   ("<AudioPause>" . emms-pause)))

(use-package! typst-ts-mode
  :custom
  (typst-ts-watch-options "--open")
  (typst-ts-mode-grammar-location (expand-file-name "tree-sitter/libtree-sitter-typst.so" user-emacs-directory))
  (typst-ts-mode-enable-raw-blocks-highlight t)
  :config
  (keymap-set typst-ts-mode-map "C-c C-c" #'typst-ts-tmenu)
  (add-to-list 'auto-mode-alist '("\.typ\'" . typst-ts-mode)))


(use-package! ox-typst
  :after org)

(use-package! lsp-mode  
  :config  
  ;; Register the language ID for your major mode  
  (add-to-list 'lsp-language-id-configuration '(typst-ts-mode . "typst"))  
    
  ;; Register the tinymist client  
  (lsp-register-client  
   (make-lsp-client  
    :new-connection (lsp-stdio-connection "tinymist")  
    :activation-fn (lsp-activate-on "tinymist")  
    :server-id 'tinymist)))

(add-hook! 'typst-ts-mode-hook #'lsp!)

(use-package! typst-overlay
  :ensure t
  :custom
  ;; Report equations that fail to compile to Flymake in Typst
  ;; buffers too, not only in org buffers (see below)
  (typst-overlay-use-flymake t)
  ;; Optional: shown values are the defaults
  (typst-overlay-scale 1.0)
  (typst-overlay-max-active-compiles 8)
  (typst-overlay-idle-refresh-delay 0.25)
  :hook ((typst-ts-mode . typst-overlay-mode)
         (typst-ts-mode . flymake-mode)
         (org-mode . typst-overlay-mode)))

(setq lsp-rust-analyzer-linked-projects ["Cargo.toml"])

(use-package! ox-reveal)
(setq org-reveal-root "https://cdn.jsdelivr.net/npm/reveal.js")

(use-package ghostel
  :ensure t)

(use-package! pest-mode
  :hook (pest-mode . flymake-mode))

(use-package! openwith
  :ensure t
  :config
  (openwith-mode 1)
  (setq openwith-associations
        '(("\\.pdf\\'" "zathura" (file)))))
