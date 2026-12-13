;; -*- mode: emacs-lisp; lexical-binding: t -*-
;; This file is loaded by Spacemacs at startup.
;; It must be stored in your home directory.

(defun dotspacemacs/layers ()
  "Layer configuration:
This function should only modify configuration layer settings."
  (setq-default
   ;; Base distribution to use. This is a layer contained in the directory
   ;; `+distribution'. For now available distributions are `spacemacs-base'
   ;; or `spacemacs'. (default 'spacemacs)
   dotspacemacs-distribution 'spacemacs

   ;; Lazy installation of layers (i.e. layers are installed only when a file
   ;; with a supported type is opened). Possible values are `all', `unused'
   ;; and `nil'. `unused' will lazy install only unused layers (i.e. layers
   ;; not listed in variable `dotspacemacs-configuration-layers'), `all' will
   ;; lazy install any layer that support lazy installation even the layers
   ;; listed in `dotspacemacs-configuration-layers'. `nil' disable the lazy
   ;; installation feature and you have to explicitly list a layer in the
   ;; variable `dotspacemacs-configuration-layers' to install it.
   ;; (default 'unused)
   dotspacemacs-enable-lazy-installation 'unused

   ;; If non-nil then Spacemacs will ask for confirmation before installing
   ;; a layer lazily. (default t)
   dotspacemacs-ask-for-lazy-installation t

   ;; List of additional paths where to look for configuration layers.
   ;; Paths must have a trailing slash (i.e. "~/.mycontribs/")
   dotspacemacs-configuration-layer-path '()

   ;; List of configuration layers to load.
   dotspacemacs-configuration-layers
   '(csv
     javascript
                                        ; ----------------------------------------------------------------
     ;; Example of useful layers you may want to use right away.
     ;; Uncomment some layer names and press `SPC f e R' (Vim style) or
     ;; `M-m f e R' (Emacs style) to install them.
     ;; ----------------------------------------------------------------
     syntax-checking
     (spell-checking :variables spell-checking-enable-by-default nil)
     auto-completion
     (colors :variables
             colors-colorize-identifiers 'all
             colors-enable-nyan-cat-progress-bar t)
     html
     emacs-lisp
     git
     (ivy :variables
          ivy-enable-advanced-buffer-information t
          ivy-enable-icons t)
     lsp
     (markdown :variables markdown-live-preview-engine 'vmd)
     (org :variables
          org-enable-appear-support t
          org-enable-transclusion-support t
          org-enable-roam-support t
          org-enable-roam-ui t)
     pdf
     (shell :variables
            close-window-with-terminal t
            shell-default-shell 'vterm
            shell-default-height 30
            shell-default-position 'bottom)
     (spotify :variables
              counsel-spotify-client-id "4739882d165547169c67c9c017742955"
              counsel-spotify-client-secret "3c6ce98e6a4b43cb9bb39b26533aa2dc")
     (treemacs :variables treemacs-use-git-mode 'deferred)
     java
     (yaml :variables yaml-enable-lsp t)
     themes-megapack
     multiple-cursors
     claude-code
     )


   ;; List of additional packages that will be installed without being wrapped
   ;; in a layer (generally the packages are installed only and should still be
   ;; loaded using load/require/use-package in the user-config section below in
   ;; this file). If you need some configuration for these packages, then
   ;; consider creating a layer. You can also put the configuration in
   ;; `dotspacemacs/user-config'. To use a local version of a package, use the
   ;; `:location' property: '(your-package :location "~/path/to/your-package/")
   ;; Also include the dependencies as they will not be resolved automatically.
   dotspacemacs-additional-packages '(nerd-icons
                                      nerd-icons-dired
                                      nerd-icons-ibuffer
                                      nerd-icons-completion
                                      treemacs-nerd-icons
                                      nerd-icons-ivy-rich
                                      chordpro-mode
                                      org-ql
                                      org-roam-timestamps
                                      (md-roam :location (recipe
                                                           :fetcher github
                                                           :repo "nobiot/md-roam"
                                                           :files ("md-roam.el")))
                                      )

   ;; A list of packages that cannot be updated.
   dotspacemacs-frozen-packages '()

   ;; A list of packages that will not be installed and loaded.
   dotspacemacs-excluded-packages '()

   ;; Defines the behaviour of Spacemacs when installing packages.
   ;; Possible values are `used-only', `used-but-keep-unused' and `all'.
   ;; `used-only' installs only explicitly used packages and deletes any unused
   ;; packages as well as their unused dependencies. `used-but-keep-unused'
   ;; installs only the used packages but won't delete unused ones. `all'
   ;; installs *all* packages supported by Spacemacs and never uninstalls them.
   ;; (default is `used-only')
   dotspacemacs-install-packages 'used-only))

(defun dotspacemacs/init ()
  "Initialization:
This function is called at the very beginning of Spacemacs startup,
before layer configuration.
It should only modify the values of Spacemacs settings."
  ;; This setq-default sexp is an exhaustive list of all the supported
  ;; spacemacs settings.
  (setq-default
   ;; Maximum allowed time in seconds to contact an ELPA repository.
   ;; (default 5)
   dotspacemacs-elpa-timeout 5

   ;; Set `gc-cons-threshold' and `gc-cons-percentage' when startup finishes.
   ;; This is an advanced option and should not be changed unless you suspect
   ;; performance issues due to garbage collection operations.
   ;; (default '(100000000 0.1))
   dotspacemacs-gc-cons '(100000000 0.1)

   ;; Set `read-process-output-max' when startup finishes.
   ;; This defines how much data is read from a foreign process.
   ;; Setting this >= 1 MB should increase performance for lsp servers
   ;; in emacs 27.
   ;; (default (* 1024 1024))
   dotspacemacs-read-process-output-max (* 1024 1024)

   ;; If non-nil then Spacelpa repository is the primary source to install
   ;; a locked version of packages. If nil then Spacemacs will install the
   ;; latest version of packages from MELPA. Spacelpa is currently in
   ;; experimental state please use only for testing purposes.
   ;; (default nil)
   dotspacemacs-use-spacelpa nil

   ;; If non-nil then verify the signature for downloaded Spacelpa archives.
   ;; (default t)
   dotspacemacs-verify-spacelpa-archives t

   ;; If non-nil then spacemacs will check for updates at startup
   ;; when the current branch is not `develop'. Note that checking for
   ;; new versions works via git commands, thus it calls GitHub services
   ;; whenever you start Emacs. (default nil)
   dotspacemacs-check-for-update nil

   ;; If non-nil, a form that evaluates to a package directory. For example, to
   ;; use different package directories for different Emacs versions, set this
   ;; to `emacs-version'. (default 'emacs-version)
   dotspacemacs-elpa-subdirectory 'emacs-version

   ;; One of `vim', `emacs' or `hybrid'.
   ;; `hybrid' is like `vim' except that `insert state' is replaced by the
   ;; `hybrid state' with `emacs' key bindings. The value can also be a list
   ;; with `:variables' keyword (similar to layers). Check the editing styles
   ;; section of the documentation for details on available variables.
   ;; (default 'vim)
   dotspacemacs-editing-style 'vim

   ;; If non-nil show the version string in the Spacemacs buffer. It will
   ;; appear as (spacemacs version)@(emacs version)
   ;; (default t)
   dotspacemacs-startup-buffer-show-version t

   ;; Specify the startup banner. Default value is `official', it displays
   ;; the official spacemacs logo. An integer value is the index of text
   ;; banner, `random' chooses a random text banner in `core/banners'
   ;; directory. A string value must be a path to an image format supported
   ;; by your Emacs build.
   ;; If the value is nil then no banner is displayed. (default 'official)
   dotspacemacs-startup-banner
   (if (display-graphic-p)
       'official      ;; when in GUI
     100)

   ;; Scale factor controls the scaling (size) of the startup banner. Default
   ;; value is `auto' for scaling the logo automatically to fit all buffer
   ;; contents, to a maximum of the full image height and a minimum of 3 line
   ;; heights. If set to a number (int or float) it is used as a constant
   ;; scaling factor for the default logo size.
   dotspacemacs-startup-banner-scale 'auto

   ;; List of items to show in startup buffer or an association list of
   ;; the form `(list-type . list-size)`. If nil then it is disabled.
   ;; Possible values for list-type are:
   ;; `recents' `recents-by-project' `bookmarks' `projects' `agenda' `todos'.
   ;; List sizes may be nil, in which case
   ;; `spacemacs-buffer-startup-lists-length' takes effect.
   ;; The exceptional case is `recents-by-project', where list-type must be a
   ;; pair of numbers, e.g. `(recents-by-project . (7 .  5))', where the first
   ;; number is the project limit and the second the limit on the recent files
   ;; within a project.
   dotspacemacs-startup-lists '((recents . 5)
                                (projects . 7))

   ;; True if the home buffer should respond to resize events. (default t)
   dotspacemacs-startup-buffer-responsive t

   ;; Show numbers before the startup list lines. (default t)
   dotspacemacs-show-startup-list-numbers t

   ;; The minimum delay in seconds between number key presses. (default 0.4)
   dotspacemacs-startup-buffer-multi-digit-delay 0.4

   ;; If non-nil, show file icons for entries and headings on Spacemacs home buffer.
   ;; This has no effect in terminal or if "nerd-icons" package or the font
   ;; is not installed. (default nil)
   dotspacemacs-startup-buffer-show-icons nil

   ;; Default major mode for a new empty buffer. Possible values are mode
   ;; names such as `text-mode'; and `nil' to use Fundamental mode.
   ;; (default `text-mode')
   dotspacemacs-new-empty-buffer-major-mode 'text-mode

   ;; Default major mode of the scratch buffer (default `text-mode')
   dotspacemacs-scratch-mode 'text-mode

   ;; If non-nil, *scratch* buffer will be persistent. Things you write down in
   ;; *scratch* buffer will be saved and restored automatically.
   dotspacemacs-scratch-buffer-persistent nil

   ;; If non-nil, `kill-buffer' on *scratch* buffer
   ;; will bury it instead of killing.
   dotspacemacs-scratch-buffer-unkillable nil

   ;; Initial message in the scratch buffer, such as "Welcome to Spacemacs!"
   ;; (default nil)
   dotspacemacs-initial-scratch-message nil

   ;; List of themes, the first of the list is loaded when spacemacs starts.
   ;; Press `SPC T n' to cycle to the next theme in the list (works great
   ;; with 2 themes variants, one dark and one light). A theme from external
   ;; package can be defined with `:package', or a theme can be defined with
   ;; `:location' to download the theme package, refer the themes section in
   ;; DOCUMENTATION.org for the full theme specifications.
   dotspacemacs-themes '(spacemacs-dark
                         spacemacs-light)

   ;; Set the theme for the Spaceline. Supported themes are `spacemacs',
   ;; `all-the-icons', `custom', `doom', `vim-powerline' and `vanilla'. The
   ;; first three are spaceline themes. `doom' is the doom-emacs mode-line.
   ;; `vanilla' is default Emacs mode-line. `custom' is a user defined themes,
   ;; refer to the DOCUMENTATION.org for more info on how to create your own
   ;; spaceline theme. Value can be a symbol or list with additional properties.
   ;; (default '(spacemacs :separator wave :separator-scale 1.5))
   dotspacemacs-mode-line-theme '(spacemacs :separator wave :separator-scale 1.5)

   ;; If non-nil the cursor color matches the state color in GUI Emacs.
   ;; (default t)
   dotspacemacs-colorize-cursor-according-to-state t

   ;; Default font or prioritized list of fonts. This setting has no effect when
   ;; running Emacs in terminal. The font set here will be used for default and
   ;; fixed-pitch faces. The `:size' can be specified as
   ;; a non-negative integer (pixel size), or a floating-point (point size).
   ;; Point size is recommended, because it's device independent. (default 10.0)
   dotspacemacs-default-font '("JetBrainsMono Nerd Font"
                               :size 10.0
                               :weight normal
                               :width normal)

   ;; Default icons font, it can be `all-the-icons' or `nerd-icons'.
   dotspacemacs-default-icons-font 'all-the-icons

   ;; The leader key (default "SPC")
   dotspacemacs-leader-key "SPC"

   ;; The key used for Emacs commands `M-x' (after pressing on the leader key).
   ;; (default "SPC")
   dotspacemacs-emacs-command-key "SPC"

   ;; The key used for Vim Ex commands (default ":")
   dotspacemacs-ex-command-key ":"

   ;; The leader key accessible in `emacs state' and `insert state'
   ;; (default "M-m")
   dotspacemacs-emacs-leader-key "M-m"

   ;; Major mode leader key is a shortcut key which is the equivalent of
   ;; pressing `<leader> m`. Set it to `nil` to disable it. (default ",")
   dotspacemacs-major-mode-leader-key ","

   ;; Major mode leader key accessible in `emacs state' and `insert state'.
   ;; (default "C-M-m" for terminal mode, "M-<return>" for GUI mode).
   ;; Thus M-RET should work as leader key in both GUI and terminal modes.
   ;; C-M-m also should work in terminal mode, but not in GUI mode.
   dotspacemacs-major-mode-emacs-leader-key (if window-system "M-<return>" "C-M-m")

   ;; These variables control whether separate commands are bound in the GUI to
   ;; the key pairs `C-i', `TAB' and `C-m', `RET'.
   ;; Setting it to a non-nil value, allows for separate commands under `C-i'
   ;; and TAB or `C-m' and `RET'.
   ;; In the terminal, these pairs are generally indistinguishable, so this only
   ;; works in the GUI. (default nil)
   dotspacemacs-distinguish-gui-tab nil

   ;; Name of the default layout (default "Default")
   dotspacemacs-default-layout-name "Default"

   ;; If non-nil the default layout name is displayed in the mode-line.
   ;; (default nil)
   dotspacemacs-display-default-layout nil

   ;; If non-nil then the last auto saved layouts are resumed automatically upon
   ;; start. (default nil)
   dotspacemacs-auto-resume-layouts nil

   ;; If non-nil, auto-generate layout name when creating new layouts. Only has
   ;; effect when using the "jump to layout by number" commands. (default nil)
   dotspacemacs-auto-generate-layout-names nil

   ;; Size (in MB) above which spacemacs will prompt to open the large file
   ;; literally to avoid performance issues. Opening a file literally means that
   ;; no major mode or minor modes are active. (default is 1)
   dotspacemacs-large-file-size 1

   ;; Location where to auto-save files. Possible values are `original' to
   ;; auto-save the file in-place, `cache' to auto-save the file to another
   ;; file stored in the cache directory and `nil' to disable auto-saving.
   ;; (default 'cache)
   dotspacemacs-auto-save-file-location 'cache

   ;; Maximum number of rollback slots to keep in the cache. (default 5)
   dotspacemacs-max-rollback-slots 5

   ;; If non-nil, the paste transient-state is enabled. While enabled, after you
   ;; paste something, pressing `C-j' and `C-k' several times cycles through the
   ;; elements in the `kill-ring'. (default nil)
   dotspacemacs-enable-paste-transient-state nil

   ;; Which-key delay in seconds. The which-key buffer is the popup listing
   ;; the commands bound to the current keystroke sequence. (default 0.4)
   dotspacemacs-which-key-delay 0.4

   ;; Which-key frame position. Possible values are `right', `bottom' and
   ;; `right-then-bottom'. right-then-bottom tries to display the frame to the
   ;; right; if there is insufficient space it displays it at the bottom.
   ;; It is also possible to use a posframe with the following cons cell
   ;; `(posframe . position)' where position can be one of `center',
   ;; `top-center', `bottom-center', `top-left-corner', `top-right-corner',
   ;; `top-right-corner', `bottom-left-corner' or `bottom-right-corner'
   ;; (default 'bottom)
   dotspacemacs-which-key-position 'bottom

   ;; Control where `switch-to-buffer' displays the buffer. If nil,
   ;; `switch-to-buffer' displays the buffer in the current window even if
   ;; another same-purpose window is available. If non-nil, `switch-to-buffer'
   ;; displays the buffer in a same-purpose window even if the buffer can be
   ;; displayed in the current window. (default nil)
   dotspacemacs-switch-to-buffer-prefers-purpose nil

   ;; Make consecutive tab key presses after commands such as
   ;; `spacemacs/alternate-buffer' (SPC TAB) cycle through previous
   ;; buffers/windows/etc. Please see the option's docstring for more information.
   ;; Set the option to t in order to enable cycling for all current and
   ;; future cycling commands. Alternatively, choose a subset of the currently
   ;; supported commands: '(alternate-buffer alternate-window). (default nil)
   dotspacemacs-enable-cycling nil

   ;; Whether side windows (such as those created by treemacs or neotree)
   ;; are kept or minimized by `spacemacs/toggle-maximize-window' (SPC w m).
   ;; (default t)
   dotspacemacs-maximize-window-keep-side-windows t

   ;; If nil, no load-hints enabled. If t, enable the `load-hints' which will
   ;; put the most likely path on the top of `load-path' to reduce walking
   ;; through the whole `load-path'. It's an experimental feature to speedup
   ;; Spacemacs on Windows. Refer the FAQ.org "load-hints" session for details.
   dotspacemacs-enable-load-hints nil

   ;; If t, enable the `package-quickstart' feature to avoid full package
   ;; loading, otherwise no `package-quickstart' attemption (default nil).
   ;; Refer the FAQ.org "package-quickstart" section for details.
   dotspacemacs-enable-package-quickstart nil

   ;; If non-nil a progress bar is displayed when spacemacs is loading. This
   ;; may increase the boot time on some systems and emacs builds, set it to
   ;; nil to boost the loading time. (default t)
   dotspacemacs-loading-progress-bar t

   ;; If non-nil the frame is fullscreen when Emacs starts up. (default nil)
   ;; (Emacs 24.4+ only)
   dotspacemacs-fullscreen-at-startup nil

   ;; If non-nil `spacemacs/toggle-fullscreen' will not use native fullscreen.
   ;; Use to disable fullscreen animations in OSX. (default nil)
   dotspacemacs-fullscreen-use-non-native nil

   ;; If non-nil the frame is maximized when Emacs starts up.
   ;; Takes effect only if `dotspacemacs-fullscreen-at-startup' is nil.
   ;; (default t) (Emacs 24.4+ only)
   dotspacemacs-maximized-at-startup t

   ;; If non-nil the frame is undecorated when Emacs starts up. Combine this
   ;; variable with `dotspacemacs-maximized-at-startup' to obtain fullscreen
   ;; without external boxes. Also disables the internal border. (default nil)
   dotspacemacs-undecorated-at-startup nil

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's active or selected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-active-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes
   ;; the transparency level of a frame when it's inactive or deselected.
   ;; Transparency can be toggled through `toggle-transparency'. (default 90)
   dotspacemacs-inactive-transparency 90

   ;; A value from the range (0..100), in increasing opacity, which describes the
   ;; transparency level of a frame background when it's active or selected. Transparency
   ;; can be toggled through `toggle-background-transparency'. (default 90)
   dotspacemacs-background-transparency 90

   ;; If non-nil show the titles of transient states. (default t)
   dotspacemacs-show-transient-state-title t

   ;; If non-nil show the color guide hint for transient state keys. (default t)
   dotspacemacs-show-transient-state-color-guide t

   ;; If non-nil unicode symbols are displayed in the mode line.
   ;; If you use Emacs as a daemon and wants unicode characters only in GUI set
   ;; the value to quoted `display-graphic-p'. (default t)
   dotspacemacs-mode-line-unicode-symbols t

   ;; If non-nil smooth scrolling (native-scrolling) is enabled. Smooth
   ;; scrolling overrides the default behavior of Emacs which recenters point
   ;; when it reaches the top or bottom of the screen. (default t)
   dotspacemacs-smooth-scrolling t

   ;; Show the scroll bar while scrolling. The auto hide time can be configured
   ;; by setting this variable to a number. (default t)
   dotspacemacs-scroll-bar-while-scrolling t

   ;; Control line numbers activation.
   ;; If set to `t', `relative' or `visual' then line numbers are enabled in all
   ;; `prog-mode' and `text-mode' derivatives. If set to `relative', line
   ;; numbers are relative. If set to `visual', line numbers are also relative,
   ;; but only visual lines are counted. For example, folded lines will not be
   ;; counted and wrapped lines are counted as multiple lines.
   ;; This variable can also be set to a property list for finer control:
   ;; '(:relative nil
   ;;   :visual nil
   ;;   :disabled-for-modes dired-mode
   ;;                       doc-view-mode
   ;;                       markdown-mode
   ;;                       org-mode
   ;;                       pdf-view-mode
   ;;                       text-mode
   ;;   :size-limit-kb 1000)
   ;; When used in a plist, `visual' takes precedence over `relative'.
   ;; (default nil)
   dotspacemacs-line-numbers nil

   ;; Code folding method. Possible values are `evil', `origami' and `vimish'.
   ;; (default 'evil)
   dotspacemacs-folding-method 'evil

   ;; If non-nil and `dotspacemacs-activate-smartparens-mode' is also non-nil,
   ;; `smartparens-strict-mode' will be enabled in programming modes.
   ;; (default nil)
   dotspacemacs-smartparens-strict-mode nil

   ;; If non-nil smartparens-mode will be enabled in programming modes.
   ;; (default t)
   dotspacemacs-activate-smartparens-mode t

   ;; If non-nil pressing the closing parenthesis `)' key in insert mode passes
   ;; over any automatically added closing parenthesis, bracket, quote, etc...
   ;; This can be temporary disabled by pressing `C-q' before `)'. (default nil)
   dotspacemacs-smart-closing-parenthesis nil

   ;; Select a scope to highlight delimiters. Possible values are `any',
   ;; `current', `all' or `nil'. Default is `all' (highlight any scope and
   ;; emphasis the current one). (default 'all)
   dotspacemacs-highlight-delimiters 'all

   ;; If non-nil, start an Emacs server if one is not already running.
   ;; (default nil)
   dotspacemacs-enable-server nil

   ;; Set the emacs server socket location.
   ;; If nil, uses whatever the Emacs default is, otherwise a directory path
   ;; like \"~/.emacs.d/server\". It has no effect if
   ;; `dotspacemacs-enable-server' is nil.
   ;; (default nil)
   dotspacemacs-server-socket-dir nil

   ;; If non-nil, advise quit functions to keep server open when quitting.
   ;; (default nil)
   dotspacemacs-persistent-server nil

   ;; List of search tool executable names. Spacemacs uses the first installed
   ;; tool of the list. Supported tools are `rg', `ag', `ack' and `grep'.
   ;; (default '("rg" "ag" "ack" "grep"))
   dotspacemacs-search-tools '("rg" "ag" "ack" "grep")

   ;; The backend used for undo/redo functionality. Possible values are
   ;; `undo-redo', `undo-fu' and `undo-tree' see also `evil-undo-system'.
   ;; Note that saved undo history does not get transferred when changing
   ;; your undo system from or to undo-tree. (default `undo-redo')"
   dotspacemacs-undo-system 'undo-redo

   ;; Format specification for setting the frame title.
   ;; %a - the `abbreviated-file-name', or `buffer-name'
   ;; %t - `projectile-project-name'
   ;; %I - `invocation-name'
   ;; %S - `system-name'
   ;; %U - contents of $USER
   ;; %b - buffer name
   ;; %f - visited file name
   ;; %F - frame name
   ;; %s - process status
   ;; %p - percent of buffer above top of window, or Top, Bot or All
   ;; %P - percent of buffer above bottom of window, perhaps plus Top, or Bot or All
   ;; %m - mode name
   ;; %n - Narrow if appropriate
   ;; %z - mnemonics of buffer, terminal, and keyboard coding systems
   ;; %Z - like %z, but including the end-of-line format
   ;; If nil then Spacemacs uses default `frame-title-format' to avoid
   ;; performance issues, instead of calculating the frame title by
   ;; `spacemacs/title-prepare' all the time.
   ;; (default "%I@%S")
   dotspacemacs-frame-title-format "%I@%S"

   ;; Format specification for setting the icon title format
   ;; (default nil - same as frame-title-format)
   dotspacemacs-icon-title-format nil

   ;; Color highlight trailing whitespace in all prog-mode and text-mode derived
   ;; modes such as c++-mode, python-mode, emacs-lisp, html-mode, rst-mode etc.
   ;; (default t)
   dotspacemacs-show-trailing-whitespace t

   ;; Delete whitespace while saving buffer. Possible values are `all'
   ;; to aggressively delete empty line and long sequences of whitespace,
   ;; `trailing' to delete only the whitespace at end of lines, `changed' to
   ;; delete only whitespace for changed lines or `nil' to disable cleanup.
   ;; The variable `global-spacemacs-whitespace-cleanup-modes' controls
   ;; which major modes have whitespace cleanup enabled or disabled
   ;; by default.
   ;; (default nil)
   dotspacemacs-whitespace-cleanup nil

   ;; If non-nil activate `clean-aindent-mode' which tries to correct
   ;; virtual indentation of simple modes. This can interfere with mode specific
   ;; indent handling like has been reported for `go-mode'.
   ;; If it does deactivate it here.
   ;; (default t)
   dotspacemacs-use-clean-aindent-mode t

   ;; Accept SPC as y for prompts if non-nil. (default nil)
   dotspacemacs-use-SPC-as-y nil

   ;; If non-nil shift your number row to match the entered keyboard layout
   ;; (only in insert state). Currently supported keyboard layouts are:
   ;; `qwerty-us', `qwertz-de' and `querty-ca-fr'.
   ;; New layouts can be added in `spacemacs-editing' layer.
   ;; (default nil)
   dotspacemacs-swap-number-row nil

   ;; Either nil or a number of seconds. If non-nil zone out after the specified
   ;; number of seconds. (default nil)
   dotspacemacs-zone-out-when-idle nil

   ;; Run `spacemacs/prettify-org-buffer' when
   ;; visiting README.org files of Spacemacs.
   ;; (default nil)
   dotspacemacs-pretty-docs nil

   ;; If nil the home buffer shows the full path of agenda items
   ;; and todos. If non-nil only the file name is shown.
   dotspacemacs-home-shorten-agenda-source nil

   ;; If non-nil then byte-compile some of Spacemacs files.
   dotspacemacs-byte-compile nil))

(defun dotspacemacs/user-env ()
  "Environment variables setup.
This function defines the environment variables for your Emacs session. By
default it calls `spacemacs/load-spacemacs-env' which loads the environment
variables declared in `~/.spacemacs.env' or `~/.spacemacs.d/.spacemacs.env'.
See the header of this file for more information."
  (spacemacs/load-spacemacs-env)
  )

(defun dotspacemacs/user-init ()
  "Initialization for user code:
This function is called immediately after `dotspacemacs/init', before layer
configuration.
It is mostly for variables that should be set before packages are loaded.
If you are unsure, try setting them in `dotspacemacs/user-config' first."
  )

(defun dotspacemacs/user-config ()
  "Configuration for user code:
This function is called at the very end of Spacemacs startup, after layer
configuration.
Put your configuration code here, except for variables that should be set
before packages are loaded."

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
    ;; Refresh every project, not just the one at point: git operations like
    ;; commits change no files, so filewatch misses them in other projects.
    (defun my/treemacs-refresh-all ()
      "Refresh all projects in the current treemacs buffer."
      (interactive)
      (treemacs-without-recenter
       (treemacs--do-refresh (current-buffer) 'all)))
    (advice-add 'treemacs-refresh :override #'my/treemacs-refresh-all)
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

  )


;; Do not write anything past this comment. This is where Emacs will
;; auto-generate custom variable definitions.
(defun dotspacemacs/emacs-custom-settings ()
  "Emacs custom settings.
This is an auto-generated function, do not modify its content directly, use
Emacs customize menu instead.
This function is called at the very end of Spacemacs initialization."
  (custom-set-variables
   ;; custom-set-variables was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(custom-enabled-themes '(doom-molokai))
   '(custom-safe-themes
     '("4594d6b9753691142f02e67b8eb0fda7d12f6cc9f1299a49b819312d6addad1d"
       "70c88c01b0b5fde9ecf3bb23d542acba45bb4c5ae0c1330b965def2b6ce6fac3"
       "be0d9f0e72a4ebc4a59c382168921b082b4dc15844bdaf1353c08157806b3321"
       "1bc640af8b000ae0275dbffefa2eb22ec91f6de53aca87221c125dc710057511"
       "01f347a923dd21661412d4c5a7c7655bf17fb311b57ddbdbd6fce87bd7e58de6" default))
   '(package-selected-packages
     '(ace-link add-node-modules-path afternoon-theme aggressive-indent alect-themes
                all-the-icons-ivy-rich ample-theme ample-zen-theme amx
                anti-zenburn-theme apropospriate-theme auto-compile
                auto-highlight-symbol auto-yasnippet badwolf-theme
                birds-of-paradise-plus-theme bubbleberry-theme busybee-theme
                catppuccin-theme centered-cursor-mode cherry-blossom-theme
                chocolate-theme chordpro-mode clean-aindent-mode clues-theme
                code-review color-identifiers-mode color-theme-sanityinc-solarized
                color-theme-sanityinc-tomorrow column-enforce-mode company-web
                counsel-css counsel-projectile counsel-spotify csv-mode
                cyberpunk-theme dakrone-theme darkmine-theme darkokai-theme
                darktooth-theme define-word devdocs diminish dired-quick-sort
                disable-mouse django-theme doom-themes dotenv-mode dracula-theme
                drag-stuff dumb-jump eat edit-indirect ef-themes elisp-def
                elisp-demos elisp-slime-nav emmet-mode emr esh-help
                eshell-prompt-extras eshell-z espresso-theme eval-sexp-fu
                evil-anzu evil-args evil-cleverparens evil-collection
                evil-easymotion evil-escape evil-evilified-state evil-exchange
                evil-goggles evil-iedit-state evil-indent-plus evil-lion
                evil-lisp-state evil-matchit evil-mc evil-nerd-commenter
                evil-numbers evil-org evil-surround evil-textobj-line evil-tutor
                evil-unimpaired evil-visual-mark-mode evil-visualstar
                exotica-theme expand-region eyebrowse eziam-themes fancy-battery
                farmhouse-themes flatland-theme flatui-theme flx flycheck-elsa
                flycheck-package flycheck-pos-tip gandalf-theme ggtags gh-md
                git-link git-messenger git-modes git-timemachine
                gitignore-templates gnuplot golden-ratio google-translate
                gotham-theme grandshell-theme grizzl groovy-imports groovy-mode
                gruber-darker-theme gruvbox-theme hc-zenburn-theme helm-make
                hemisu-theme heroku-theme hide-comnt highlight-indentation
                highlight-numbers highlight-parentheses hl-todo holy-mode
                hungry-delete hybrid-mode impatient-mode import-js indent-guide
                info+ inkpot-theme inspector ir-black-theme ivy-avy ivy-hydra
                ivy-purpose ivy-xref ivy-yasnippet jazz-theme jbeans-theme js-doc
                js2-mode js2-refactor kaolin-themes light-soap-theme link-hint
                livid-mode lorem-ipsum lsp-ivy lsp-java lsp-origami lsp-ui
                lush-theme macrostep madhat2r-theme markdown-toc material-theme
                maven-test-mode md-roam minimal-theme moe-theme molokai-theme
                monochrome-theme monokai-theme multi-line multi-term multi-vterm
                multiple-cursors mustang-theme mvn nameless naquadah-theme
                nerd-icons-completion nerd-icons-dired nerd-icons-ibuffer
                nerd-icons-ivy-rich noctilux-theme nodejs-repl npm-mode nyan-mode
                obsidian-theme occidental-theme oldlace-theme
                omtose-phellack-themes open-junk-file org-cliplink org-contrib
                org-download org-mime org-pomodoro org-present org-projectile
                org-rich-yank org-superstar organic-green-theme orgit-forge
                overseer page-break-lines paradox password-generator pcre2el
                pdf-view-restore phoenix-dark-mono-theme phoenix-dark-pink-theme
                planet-theme popwin prettier-js professional-theme pug-mode
                purple-haze-theme quickrun railscasts-theme rainbow-delimiters
                rainbow-identifiers rainbow-mode rebecca-theme restart-emacs
                reverse-theme sass-mode scss-mode seti-theme shell-pop skewer-mode
                slim-mode smeargle smyx-theme soft-charcoal-theme
                soft-morning-theme soft-stone-theme solarized-theme soothe-theme
                space-doc spacegray-theme spaceline spacemacs-purpose-popwin
                spacemacs-whitespace-cleanup spotify string-edit-at-point
                string-inflection subatomic-theme subatomic256-theme
                sublime-themes sunny-day-theme symbol-overlay symon tagedit
                tango-2-theme tango-plus-theme tangotango-theme tao-theme
                term-cursor terminal-here tern toc-org toxi-theme treemacs-evil
                treemacs-icons-dired treemacs-magit treemacs-nerd-icons
                treemacs-persp treemacs-projectile twilight-anti-bright-theme
                twilight-bright-theme twilight-theme ujelly-theme underwater-theme
                undo-fu-session vi-tilde-fringe vmd-mode volatile-highlights vundo
                web-beautify web-mode wgrep white-sand-theme winum writeroom-mode
                ws-butler yaml-mode yasnippet-snippets zen-and-art-theme
                zenburn-theme zonokai-emacs)))
  (custom-set-faces
   ;; custom-set-faces was added by Custom.
   ;; If you edit it by hand, you could mess it up, so be careful.
   ;; Your init file should contain only one such instance.
   ;; If there is more than one, they won't work right.
   '(default ((t (:background nil)))))
  )
