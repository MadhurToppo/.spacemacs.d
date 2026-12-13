;;; user-config.el --- Spacemacs user configuration -*- lexical-binding: t -*-

;;; Commentary:

;; Body of `dotspacemacs/user-config': all user configuration, loaded from
;; init.el at the very end of Spacemacs startup, after layer configuration.

;;; Code:

;; Enable icons in Ivy/Counsel
(require 'nerd-icons-ivy-rich)
(nerd-icons-ivy-rich-mode 1)
(ivy-rich-mode 1)

;; Enable nerd icons
(require 'nerd-icons)
(require 'nerd-icons-dired)
(add-hook 'dired-mode-hook #'nerd-icons-dired-mode)
(add-hook 'ibuffer-mode-hook #'nerd-icons-ibuffer-mode)
(require 'nerd-icons-completion)
(nerd-icons-completion-mode)

;; Treemacs icons: doom-themes' colorful nerd-icons theme
(setq doom-themes-treemacs-theme "doom-colors")
(doom-themes-treemacs-config)

(setq lsp-headerline-breadcrumb-icons-enable nil)

;; Org-mode customization
;; (setq org-hide-leading-stars t)
(setq org-superstar-leading-bullet nil)
(setq org-startup-indented t)
(setq org-startup-folded t)
(spaceline-toggle-org-clock-on)
(setq org-duration-format (quote h:mm))
(setq org-agenda-span 'day)

;; Define todo states
(setq org-todo-keywords
      '((sequence "TODO(t)" "DOING(d)" "|" "DONE(D)" "REJECTED(r)")))

;; Set todo keyword colors
(setq org-todo-keyword-faces
      (quote (("TODO" :foreground "orange" :weight bold)
              ("DOING" :foreground "magenta" :weight bold)
              ("DONE" :foreground "dark green" :weight bold)
              ("REJECTED" :foreground "dark green" :weight bold))))

;; Summary hook
(defun my/org-summary-todo (n-done n-not-done)
  (let (org-log-done org-todo-log-states)
    (when (= n-not-done 0)
      (org-todo "DONE"))))

(add-hook 'org-after-todo-statistics-hook #'my/org-summary-todo)

;; Propagate to parents, always overwrite
(defun my/org-propagate-todo-upwards (state)
  "Propagate STATE to all parent headings."
  (save-excursion
    (while (org-up-heading-safe)
      ;; just set parent to STATE, no special DONE guard
      (when (member state org-todo-keywords-1)
        (org-todo state)))))

;; Hook to capture the new state change
(defun my/org-after-todo-state-change ()
  (when (and org-state (member org-state org-todo-keywords-1))
    (my/org-propagate-todo-upwards org-state)))

(add-hook 'org-after-todo-state-change-hook #'my/org-after-todo-state-change)

;; Load org agenda files
(load-library "find-lisp")
(add-hook 'org-agenda-mode-hook (lambda ()
                                  (setq org-agenda-files
                                        (find-lisp-find-files "~/workspace/journal" "\.org$"))))

;; Treemacs look: doom-colors icons, thin indent guides
(with-eval-after-load 'treemacs
  (setq treemacs-width 32
        treemacs-collapse-dirs 3
        treemacs-show-cursor nil
        treemacs-user-mode-line-format 'none
        treemacs-indentation 1
        treemacs-indentation-string (propertize " │ " 'face 'font-lock-comment-face))
  (treemacs-git-commit-diff-mode t)
  (treemacs-fringe-indicator-mode 'only-when-focused)
  ;; doom-themes only defines GUI icons (TUI ones are blank); nerd-icons
  ;; are font glyphs, so reuse them in terminal frames too.
  (defun my/treemacs-doom-tui-icons (&rest _)
    (when (string-prefix-p "doom-" (treemacs-theme->name treemacs--current-theme))
      (let ((tui (treemacs-theme->tui-icons treemacs--current-theme)))
        (ht-each (lambda (k v) (ht-set! tui k v))
                 (treemacs-theme->gui-icons treemacs--current-theme)))))
  (advice-add 'treemacs-load-theme :after #'my/treemacs-doom-tui-icons)
  (my/treemacs-doom-tui-icons)
  ;; Refresh every project, not just the one at point: git operations like
  ;; commits change no files, so filewatch misses them in other projects.
  (defun my/treemacs-refresh-all ()
    "Refresh all projects in the current treemacs buffer."
    (interactive)
    (treemacs-without-recenter
     (treemacs--do-refresh (current-buffer) 'all))
    ;; as `treemacs-refresh' does, e.g. to update the ↑N/↓N commit diff
    (dolist (project (treemacs-workspace->projects (treemacs-current-workspace)))
      (unless (treemacs-project->is-disabled? project)
        (run-hook-with-args 'treemacs-post-project-refresh-functions project))))
  (advice-add 'treemacs-refresh :override #'my/treemacs-refresh-all))

;; Treemacs rainbow colors:
;; Colors every treemacs file, folder and project (name and icon) from a hash
;; of its full path, using the colors layer's rainbow-identifiers palette.
;; Git modified (theme pink), untracked and ignored colors override it.
;; Expects the doom-colors treemacs theme set up above.
(with-eval-after-load 'treemacs
  ;; Rainbow colors: each file/folder gets a color from a hash of its full
  ;; path, using the colors layer's rainbow-identifiers palette.
  (defun my/treemacs-rainbow-color (path)
    (when (require 'rainbow-identifiers nil t)
      (let ((face (funcall rainbow-identifiers-choose-face-function
                           (rainbow-identifiers--hash-function
                            (directory-file-name path)))))
        (if (symbolp face)
            (face-attribute face :foreground nil t)
          (plist-get (car face) :foreground)))))
  (defun my/treemacs-tint-icon (icon color)
    "Copy ICON, recoloring its last nerd-icons glyph to COLOR."
    (let ((icon (copy-sequence icon))
          (pos (length icon))
          (display (get-text-property 0 'display icon))
          plist)
      (if (stringp display)
          ;; some icons are " " displayed as the real icon string
          (put-text-property 0 (length icon) 'display
                             (my/treemacs-tint-icon display color) icon)
        (while (and (> pos 0) (not plist))
          (setq pos (1- pos))
          (let ((face (get-text-property pos 'face icon)))
            (setq plist (if (keywordp (car-safe face))
                            face
                          (seq-find (lambda (f) (keywordp (car-safe f)))
                                    (ensure-list face))))
            (unless (plist-get plist :family)
              (setq plist nil))))
        (when plist
          (put-text-property pos (1+ pos) 'face
                             (plist-put (copy-sequence plist) :foreground color)
                             icon)))
      (put-text-property 0 1 'my-rainbow t icon)
      (put-text-property 0 1 'my-rainbow-color color icon)
      icon))
  (defun my/treemacs-dir-icon (name state gui)
    "Folder icon for NAME in STATE; named folders get their nerd-icons glyph."
    (let ((spec (nerd-icons-match-to-alist name nerd-icons-dir-icon-alist))
          (face 'doom-themes-treemacs-file-face))
      (if spec
          (concat (nerd-icons-octicon (if (equal state "open")
                                          "nf-oct-chevron_down"
                                        "nf-oct-chevron_right")
                                      :face face :height 0.75 :v-adjust 0.1)
                  "\t" (funcall (car spec) (cadr spec) :face face :v-adjust 0) "\t")
        (ht-get gui (if (equal state "open") 'dir-open 'dir-closed)))))
  ;; Treemacs looks icons up by name before extension ("<file name>",
  ;; "<dir>-open"/"<dir>-closed"), so register a tinted icon per name
  ;; before it's first rendered (named folders also get their glyph here).
  ;; Same-named items at other paths are recolored per line by
  ;; `my/treemacs-sync-icon-color'.
  (defun my/treemacs-register-icons (files)
    (when (string-prefix-p "doom-" (treemacs-theme->name treemacs--current-theme))
      (let ((gui (treemacs-theme->gui-icons treemacs--current-theme))
            (tui (treemacs-theme->tui-icons treemacs--current-theme)))
        (dolist (file files)
          (let* ((name (file-name-nondirectory (directory-file-name file)))
                 (dir (file-directory-p file))
                 (key (downcase (if dir (string-remove-prefix "." name) name))))
            (cond
             ((string-empty-p key))
             (dir
              (unless (get-text-property
                       0 'my-rainbow (or (ht-get gui (concat key "-closed")) " "))
                (when-let* ((color (my/treemacs-rainbow-color file)))
                  (dolist (state '("open" "closed"))
                    (let ((icon (my/treemacs-tint-icon
                                 (my/treemacs-dir-icon name state gui) color)))
                      (ht-set! gui (format "%s-%s" key state) icon)
                      (ht-set! tui (format "%s-%s" key state) icon))))))
             ;; skip names already in the table: ours, or an extension key
             ;; (a file named "org" must not recolor every .org file)
             ((ht-contains? gui key))
             (t
              (when-let* ((color (my/treemacs-rainbow-color file)))
                (let ((icon (my/treemacs-tint-icon
                             (ht-get gui (treemacs--file-extension key)
                                     (ht-get gui 'fallback))
                             color)))
                  (ht-set! gui key icon)
                  (ht-set! tui key icon)))))))))
    files)
  (advice-add 'treemacs--filter-files-to-be-shown
              :filter-return #'my/treemacs-register-icons)
  (defun my/treemacs-rainbow-names (files)
    (dolist (file files)
      (when-let* ((color (my/treemacs-rainbow-color file)))
        (treemacs-set-annotation-face
         file
         ;; :inherit first, or the inherited foreground overrides ours
         `(:inherit ,(if (file-directory-p file)
                         'treemacs-directory-face
                       'treemacs-file-face)
           :foreground ,color)
         "my-rainbow")))
    files)
  (advice-add 'treemacs--filter-files-to-be-shown
              :filter-return #'my/treemacs-rainbow-names)
  ;; Files created/replaced while shown (e.g. by `git checkout') are inserted
  ;; one by one, bypassing the filter above.
  (defun my/treemacs-rainbow-single-node (path &rest _)
    (my/treemacs-register-icons (list path))
    (my/treemacs-rainbow-names (list path)))
  (advice-add 'treemacs-do-insert-single-node :before #'my/treemacs-rainbow-single-node)
  ;; Git status beats rainbow for modified/untracked/ignored items, on both
  ;; name and icon. Treemacs appends the git face after annotation faces, so
  ;; whenever the buffer changes, move such a git face to the front, then
  ;; recolor each touched line's icon to match its name.
  (defconst my/treemacs-git-override-faces
    '(treemacs-git-modified-face
      treemacs-git-untracked-face
      treemacs-git-ignored-face))
  ;; Modified in the theme's pink (org level-1 bullets), not violet
  (custom-theme-set-faces
   'user
   '(treemacs-git-modified-face
     ((t :foreground unspecified :inherit font-lock-keyword-face))))
  (defun my/treemacs-face-list (face)
    "FACE as a proper list; treemacs may build a dotted
(ANNOTATION-FACE . GIT-FACE) list, whose tail Emacs ignores."
    (if (or (symbolp face) (keywordp (car-safe face)))
        (and face (list face))
      (let (faces)
        (while (consp face)
          (push (pop face) faces))
        (when face (push face faces))
        (nreverse faces))))
  (defun my/treemacs-glyph-plist (face)
    "The nerd-icons face plist within FACE, if any."
    (seq-find (lambda (f) (plist-get f :family))
              (seq-filter (lambda (f) (keywordp (car-safe f)))
                          (my/treemacs-face-list face))))
  (defun my/treemacs-sync-icon-color (bol eol)
    "Color the icon on the line BOL..EOL like its name: git or rainbow."
    (when-let* ((btn (text-property-not-all bol eol 'button nil))
                (path (get-text-property btn :path))
                ((stringp path))
                ((> (or (get-text-property btn :depth) 0) 0))
                (color (let ((git (car (memq (car (my/treemacs-face-list
                                                    (get-text-property btn 'face)))
                                             my/treemacs-git-override-faces))))
                         (if git
                             (face-attribute git :foreground nil t)
                           (my/treemacs-rainbow-color path))))
                (pos btn))
      (while (and (> pos bol)
                  (not (my/treemacs-glyph-plist (get-text-property (1- pos) 'face)))
                  (not (stringp (get-text-property (1- pos) 'display))))
        (setq pos (1- pos)))
      (when (> pos bol)
        (let ((display (get-text-property (1- pos) 'display))
              (plist (my/treemacs-glyph-plist (get-text-property (1- pos) 'face))))
          (cond
           ;; fallback icons are " " displayed as the real icon string
           ((stringp display)
            (unless (equal (get-text-property 0 'my-rainbow-color display) color)
              (put-text-property (1- pos) pos 'display
                                 (my/treemacs-tint-icon display color))))
           ((not (equal (plist-get plist :foreground) color))
            (put-text-property (1- pos) pos 'face
                               (plist-put (copy-sequence plist) :foreground color))))))))
  (defun my/treemacs-git-face-first (beg end &rest _)
    ;; errors would make Emacs drop this hook, so never signal
    (ignore-errors
      (let ((pos beg))
        (while (< pos end)
          (let ((next (next-single-property-change pos 'face nil end))
                (face (get-text-property pos 'face)))
            (when (and (consp face) (not (keywordp (car face))))
              (let ((faces (my/treemacs-face-list face)))
                (when-let* ((git (seq-find (lambda (f) (memq f my/treemacs-git-override-faces))
                                           (cdr faces))))
                  (put-text-property pos next 'face (cons git (remq git faces))))))
            (setq pos next))))
      ;; also on deletions (beg = end): toggling a folder inserts the new
      ;; icon before deleting the old one
      (save-excursion
        (goto-char beg)
        (let ((last (save-excursion (goto-char end) (line-end-position))))
          (while (progn
                   (my/treemacs-sync-icon-color (line-beginning-position)
                                                (line-end-position))
                   (and (< (line-end-position) last) (zerop (forward-line 1)))))))))
  (defun my/treemacs-git-face-first-setup ()
    (add-hook 'after-change-functions #'my/treemacs-git-face-first nil t))
  (add-hook 'treemacs-mode-hook #'my/treemacs-git-face-first-setup)
  ;; Projects: color each root's name and icon by the project path. Root
  ;; icons come from the buffer-local `treemacs-icon-root-open'/`-closed'
  ;; (not defvar'd, hence `cl-progv'), read when a root is drawn or toggled.
  (defun my/treemacs-with-root-icons (project fn &rest args)
    (let ((color (and project
                      (my/treemacs-rainbow-color (treemacs-project->path project))))
          (open (bound-and-true-p treemacs-icon-root-open))
          (closed (bound-and-true-p treemacs-icon-root-closed)))
      (if (and color (stringp open) (stringp closed))
          (cl-progv '(treemacs-icon-root-open treemacs-icon-root-closed)
              (list (my/treemacs-tint-icon open color)
                    (my/treemacs-tint-icon closed color))
            (apply fn args))
        (apply fn args))))
  (defun my/treemacs-root-element-advice (fn project)
    (my/treemacs-with-root-icons project fn project))
  (defun my/treemacs-root-toggle-advice (fn btn &rest args)
    (apply #'my/treemacs-with-root-icons
           (treemacs-button-get btn :project) fn btn args))
  (defun my/treemacs-root-face-advice (fn project)
    (let ((face (funcall fn project)))
      (if-let* (((eq face 'treemacs-root-face))
                (color (my/treemacs-rainbow-color (treemacs-project->path project)))
                (spec `(:inherit treemacs-root-face :foreground ,color)))
          ;; also as an annotation: re-applying the git commit-diff suffix
          ;; (↑N) otherwise resets the root to its plain :default-face
          (progn (treemacs-set-annotation-face
                  (treemacs-project->path project) spec "my-rainbow")
                 spec)
        face)))
  (advice-add 'treemacs--add-root-element :around #'my/treemacs-root-element-advice)
  (advice-add 'treemacs--expand-root-node :around #'my/treemacs-root-toggle-advice)
  (advice-add 'treemacs--collapse-root-node :around #'my/treemacs-root-toggle-advice)
  (advice-add 'treemacs--root-face :around #'my/treemacs-root-face-advice))

;; Add org-mode priorities
(setq org-highest-priority ?A
      org-default-priority ?B
      org-lowest-priority ?D)

;; Set org-mode priority colors
(setq org-priority-faces '((?A . (:foreground "green"))
                           (?B . (:foreground "magenta"))
                           (?C . (:foreground "orange"))
                           (?D . (:foreground "yellow"))))

;; Set counsel default search engine to google
(setq counsel-search-engine 'google)

;; Disable ivy counsel fuzzy search
(setq ivy-initial-inputs-alist nil)

;; Change org pomodoro timer
;; (setq org-pomodoro-length 60)
;; (setq org-pomodoro-short-break-length 5)
;; (setq org-pomodoro-long-break-length 60)
;; (setq org-pomodoro-long-break-frequency 60)

;; Pomodoro timer for 5 minutes
(defun org-pomodoro-5 ()
  (interactive)
  (let ((orig org-pomodoro-length))
    (setq org-pomodoro-length 5)
    (unwind-protect
        (org-pomodoro)
      (setq org-pomodoro-length orig))))

;; Set vterm timer delay to improve performance
(setq vterm-timer-delay 0.005)

;; Increase to 1 MB from default 4 KB, which is too low for TUI apps like lazygit
(setq read-process-output-max (* 1024 1024)) ;; 1 MB

;; Org-roaM
(use-package org-roam
  :ensure t
  :custom
  (org-roam-directory (file-truename "~/workspace/journal"))
  (org-roam-dailies-directory "diary/")
  (org-roam-file-extensions '("org" "md"))
  ;; Keep AI/agent tooling files out of the roam database
  (org-roam-file-exclude-regexp
   '("^\\.github/" "^\\.opencode/" "/node_modules/" "^\\.git/"))
  (org-roam-dailies-capture-templates
   '(("d" "default" entry "* %?"
      :target (file+head "%<%Y/%m.%b/%m-%d-%a>.org"
                         "#+title: %<%m-%d-%a>\n"))))
  :config
  ;; md-roam must be active before org-roam-db-autosync-mode is turned on
  (use-package md-roam
    :custom
    (md-roam-file-extension "md")
    :config
    ;; Pandoc citation keys must start with a letter, digit or `_'. The
    ;; default regex also accepts `@-' (e.g. `curl --data-binary @-' in
    ;; code blocks), which org-roam-ui then shows as an empty "-" node.
    (setq md-roam-regex-in-text-citation-2
          "\\(?:[^[:alnum:]]\\|^\\)\\(-?@\\)\\([a-zA-Z0-9_][-a-zA-Z0-9_+:]*\\)")
    (md-roam-mode 1))

  ;; md-roam does not implement an ID-creation path, so `org-id-get-create'
  ;; fails in markdown buffers. This adds the equivalent for .md files.
  (defun md-roam-insert-id-title ()
    "Insert `title' and `id' YAML front matter in the current markdown buffer.
Both are set to the file name without its extension.  Creates the
front matter block if absent, otherwise only adds the missing keys.
Return the id, like `org-id-get-create' does."
    (interactive)
    (unless (buffer-file-name (buffer-base-buffer))
      (user-error "Buffer is not visiting a file"))
    (unless (md-roam--markdown-file-p (buffer-file-name (buffer-base-buffer)))
      (user-error "Not a md-roam markdown file"))
    (let ((name (file-name-base (buffer-file-name (buffer-base-buffer))))
          (had-id (md-roam-get-id))
          (had-title (md-roam-get-title)))
      (if (and had-id had-title)
          (progn (message "Front matter already has title and id") had-id)
        (save-excursion
          (goto-char (point-min))
          (if (md-roam-get-yaml-front-matter-endpoint)
              (progn
                (re-search-forward md-roam-regex-yaml-font-matter-beginning 4 t 1)
                (forward-line 1)
                (unless had-title (insert "title: " name "\n"))
                (unless had-id (insert "id: " name "\n")))
            (insert "---\ntitle: " name "\nid: " name "\n---\n\n")))
        (when (buffer-modified-p) (save-buffer))
        (message "Added front matter: %s" name))))

  ;; Show each note's folder and tags in `org-roam-node-find'/insert
  (cl-defmethod org-roam-node-folder ((node org-roam-node))
    (let ((dir (file-name-directory
                (file-relative-name (org-roam-node-file node) org-roam-directory))))
      (if dir (directory-file-name dir) "")))
  (setq org-roam-node-display-template
        (concat "${title:*} "
                (propertize "${folder:28}" 'face 'shadow) " "
                (propertize "${tags:20}" 'face 'org-tag)))

  ;; Backlinks buffer also lists notes that mention the title without a link
  (setq org-roam-mode-sections
        (list #'org-roam-backlinks-section
              #'org-roam-reflinks-section
              #'org-roam-unlinked-references-section))

  ;; Capture templates: markdown notes get filename-based kebab-case ids
  (cl-defmethod org-roam-node-kebab ((node org-roam-node))
    (replace-regexp-in-string "_" "-" (org-roam-node-slug node)))
  (defun my/roam-md-template (key name dir)
    `(,key ,name plain "%?"
           :target (file+head ,(concat dir "/${kebab}.md")
                              "---\ntitle: ${kebab}\nid: ${kebab}\n---\n\n# ${title}\n\n")
           :unnarrowed t))
  ;; org-roam positions plain captures by org entry boundaries; in markdown the
  ;; `id:' line above the closing `---' parses as a setext heading, so the body
  ;; would land inside the front matter.  Insert at end of file instead.
  (defun my/md-roam-capture-at-end (orig &optional pos)
    (if (md-roam--markdown-file-p (buffer-file-name (buffer-base-buffer)))
        (goto-char (point-max))
      (funcall orig pos)))
  (advice-add 'org-roam-capture--adjust-point-for-capture-type :around
              #'my/md-roam-capture-at-end)
  (setq org-roam-capture-templates
        `(("d" "default" plain "%?"
           :target (file+head "%<%Y%m%d%H%M%S>-${slug}.org" "#+title: ${title}\n")
           :unnarrowed t)
          ("t" "TR note")
          ,@(mapcar (lambda (c) (apply #'my/roam-md-template c))
                    '(("th" "harbor" "notes/tr/harbor")
                      ("ti" "infra" "notes/tr/infra")
                      ("tr" "iris" "notes/tr/iris")
                      ("tb" "hbs" "notes/tr/hbs")
                      ("tw" "workday" "notes/tr/workday")
                      ("tt" "tokens" "notes/tr/tokens")))
          ("s" "Software development note")
          ,@(mapcar (lambda (c) (apply #'my/roam-md-template c))
                    '(("sb" "books" "notes/software-development/books")
                      ("sd" "dsa" "notes/software-development/dsa")
                      ("si" "interviews" "notes/software-development/interviews")
                      ("ss" "system-design" "notes/software-development/system-design")
                      ("st" "technologies" "notes/software-development/technologies")))
          ,(my/roam-md-template "g" "German note" "notes/german")))

  ;; ctime/mtime properties on org nodes.  Only org buffers with a node at
  ;; point: unguarded it writes org drawers into markdown files and errors
  ;; on save in diary files that have no ID.
  (use-package org-roam-timestamps
    :config
    (setq org-roam-timestamps-remember-timestamps nil
          org-roam-timestamps-timestamp-parent-file nil)
    (defun my/org-roam-timestamps-applicable-p (&rest _)
      (and (derived-mode-p 'org-mode) (org-roam-node-at-point)))
    (advice-add 'org-roam-timestamps--on-save :before-while
                #'my/org-roam-timestamps-applicable-p)
    (org-roam-timestamps-mode 1))

  (org-roam-db-autosync-mode))

;; Open org-roam-ui as a standalone Chrome app window instead of a tab
(setq org-roam-ui-browser-function
      (lambda (url)
        (start-process "org-roam-ui-browser" nil "google-chrome"
                       (concat "--app=" url))))

;; Journal search and saved org-ql queries
(defun my/journal-org-files ()
  "Org files in the journal, excluding git and local-only folders."
  (seq-remove (lambda (f) (string-match-p "/\\(\\.git\\|references\\|\\.obsidian\\)/" f))
              (directory-files-recursively org-roam-directory "\\.org\\'")))

(defun my/journal-search ()
  "Full-text search across all journal notes (org and md)."
  (interactive)
  (counsel-rg nil org-roam-directory))

(with-eval-after-load 'org-ql-view
  (setq org-ql-views
        '(("Journal: open tasks"
           :buffers-files my/journal-org-files
           :query (todo "TODO" "DOING")
           :sort (priority date))
          ("Journal: scheduled up to next 7 days"
           :buffers-files my/journal-org-files
           :query (and (not (done)) (scheduled :to 7))
           :sort (date priority))
          ("Journal: closed in last 7 days"
           :buffers-files my/journal-org-files
           :query (closed :from -7)
           :sort (date)))))

(spacemacs/set-leader-keys
  "aors" 'my/journal-search
  "aorq" 'org-ql-view
  "aorQ" 'org-ql-search)

;; Workaround for https://github.com/alphapapa/org-ql/issues/498: the query
;; string parser calls `eval' without LEXICAL, which Emacs 31's peg rejects
;; ("Assertion failed: lexical-binding").  Force lexical eval while parsing.
(defun my/org-ql--eval-lexically (eval form &optional lexical)
  (funcall eval form (or lexical t)))
(defun my/org-ql--parse-lexically (parse &rest args)
  (advice-add 'eval :around #'my/org-ql--eval-lexically)
  (unwind-protect (apply parse args)
    (advice-remove 'eval #'my/org-ql--eval-lexically)))
;; org-ql redefines the parser with `fset' when predicates change, dropping
;; any advice, so re-apply it each time.
(defun my/org-ql--fix-parser (&rest _)
  (advice-add 'org-ql--query-string-to-sexp :around #'my/org-ql--parse-lexically))
(with-eval-after-load 'org-ql
  (my/org-ql--fix-parser)
  (advice-add 'org-ql--def-query-string-to-sexp-fn :after #'my/org-ql--fix-parser))

;; Spell checking for notes; enchant-2 wraps the system hunspell dictionaries
(setq ispell-program-name "enchant-2"
      ispell-dictionary "en_US")
(defun my/notes-flyspell ()
  "Spell check org/markdown notes, except German study notes."
  (unless (and buffer-file-name
               (string-match-p "/notes/german/" buffer-file-name))
    (flyspell-mode 1)))
(add-hook 'org-mode-hook #'my/notes-flyspell)
(add-hook 'markdown-mode-hook #'my/notes-flyspell)

;; Thin, subtle vertical divider: same gray as treemacs indent guides,
;; no background block; 1px window divider in GUI frames
(set-display-table-slot standard-display-table
                        'vertical-border
                        (make-glyph-code ?│))
(custom-theme-set-faces
 'user
 '(vertical-border ((t :foreground unspecified :background unspecified
                       :inherit font-lock-comment-face))))
(setq window-divider-default-places 'right-only
      window-divider-default-right-width 1)
(window-divider-mode 1)

;; Enable Org Habit module
(add-to-list 'org-modules 'org-habit)

;; Show Todos children in Org-agenda
;; (with-eval-after-load 'org-agenda
;;   (defun my/org-has-children ()
;;     (if (save-excursion (org-goto-first-child)) "▶" " ")
;;     )
;;   (add-to-list 'org-agenda-prefix-format '(
;;                                            agenda  . "%i%-3:(my/org-has-children) %-12:c%?-12t% s "
;;                                            ))
;;   )

;;; user-config.el ends here
