;; Note: The remaining typed commands will get appended
;; at runtime.

(require-builtin helix/core/typable as helix.)

(provide goto-column)

;;@doc
;; Move the cursor to the given character index within the same line
(define (goto-column col [extend #false])
  (helix.goto-column col extend))

(provide goto-line)

;;@doc
;; Move the cursor to the given line
(define (goto-line line [extend #false])
  (helix.goto-line line extend))

(provide exit)

;;@doc
;;Write changes to disk if the buffer is modified and then quit. Accepts an optional path (:exit some/path.txt).
(define (exit . args)
    (helix.exit args))

(provide exit!)

;;@doc
;;Force write changes to disk, creating necessary subdirectories, if the buffer is modified and then quit. Accepts an optional path (:exit! some/path.txt).
(define (exit! . args)
    (helix.exit! args))

(provide quit)

;;@doc
;;Close the current view.
(define (quit . args)
    (helix.quit args))

(provide quit!)

;;@doc
;;Force close the current view, ignoring unsaved changes.
(define (quit! . args)
    (helix.quit! args))

(provide open)

;;@doc
;;Open a file from disk into the current view.
(define (open . args)
    (helix.open args))

(provide buffer-close)

;;@doc
;;Close the current buffer.
(define (buffer-close . args)
    (helix.buffer-close args))

(provide buffer-close!)

;;@doc
;;Close the current buffer forcefully, ignoring unsaved changes.
(define (buffer-close! . args)
    (helix.buffer-close! args))

(provide buffer-close-others)

;;@doc
;;Close all buffers but the currently focused one.
(define (buffer-close-others . args)
    (helix.buffer-close-others args))

(provide buffer-close-others!)

;;@doc
;;Force close all buffers but the currently focused one.
(define (buffer-close-others! . args)
    (helix.buffer-close-others! args))

(provide buffer-close-all)

;;@doc
;;Close all buffers without quitting.
(define (buffer-close-all . args)
    (helix.buffer-close-all args))

(provide buffer-close-all!)

;;@doc
;;Force close all buffers ignoring unsaved changes without quitting.
(define (buffer-close-all! . args)
    (helix.buffer-close-all! args))

(provide buffer-next)

;;@doc
;;Goto next buffer.
(define (buffer-next . args)
    (helix.buffer-next args))

(provide buffer-previous)

;;@doc
;;Goto previous buffer.
(define (buffer-previous . args)
    (helix.buffer-previous args))

(provide write)

;;@doc
;;Write changes to disk. Accepts an optional path (:write some/path.txt)
(define (write . args)
    (helix.write args))

(provide write!)

;;@doc
;;Force write changes to disk creating necessary subdirectories. Accepts an optional path (:write! some/path.txt)
(define (write! . args)
    (helix.write! args))

(provide write-buffer-close)

;;@doc
;;Write changes to disk and closes the buffer. Accepts an optional path (:write-buffer-close some/path.txt)
(define (write-buffer-close . args)
    (helix.write-buffer-close args))

(provide write-buffer-close!)

;;@doc
;;Force write changes to disk creating necessary subdirectories and closes the buffer. Accepts an optional path (:write-buffer-close! some/path.txt)
(define (write-buffer-close! . args)
    (helix.write-buffer-close! args))

(provide new)

;;@doc
;;Create a new scratch buffer.
(define (new . args)
    (helix.new args))

(provide format)

;;@doc
;;Format the file using an external formatter or language server.
(define (format . args)
    (helix.format args))

(provide indent-style)

;;@doc
;;Set the indentation style for editing. ('t' for tabs or 1-16 for number of spaces.)
(define (indent-style . args)
    (helix.indent-style args))

(provide line-ending)

;;@doc
;;Set the document's default line ending. Options: crlf, lf.
(define (line-ending . args)
    (helix.line-ending args))

(provide earlier)

;;@doc
;;Jump back to an earlier point in edit history. Accepts a number of steps or a time span.
(define (earlier . args)
    (helix.earlier args))

(provide later)

;;@doc
;;Jump to a later point in edit history. Accepts a number of steps or a time span.
(define (later . args)
    (helix.later args))

(provide write-quit)

;;@doc
;;Write changes to disk and close the current view. Accepts an optional path (:wq some/path.txt)
(define (write-quit . args)
    (helix.write-quit args))

(provide write-quit!)

;;@doc
;;Write changes to disk and close the current view forcefully. Accepts an optional path (:wq! some/path.txt)
(define (write-quit! . args)
    (helix.write-quit! args))

(provide write-all)

;;@doc
;;Write changes from all buffers to disk.
(define (write-all . args)
    (helix.write-all args))

(provide write-all!)

;;@doc
;;Forcefully write changes from all buffers to disk creating necessary subdirectories.
(define (write-all! . args)
    (helix.write-all! args))

(provide write-quit-all)

;;@doc
;;Write changes from all buffers to disk and close all views.
(define (write-quit-all . args)
    (helix.write-quit-all args))

(provide write-quit-all!)

;;@doc
;;Forcefully write changes from all buffers to disk, creating necessary subdirectories, and close all views (ignoring unsaved changes).
(define (write-quit-all! . args)
    (helix.write-quit-all! args))

(provide quit-all)

;;@doc
;;Close all views.
(define (quit-all . args)
    (helix.quit-all args))

(provide quit-all!)

;;@doc
;;Force close all views ignoring unsaved changes.
(define (quit-all! . args)
    (helix.quit-all! args))

(provide cquit)

;;@doc
;;Quit with exit code (default 1). Accepts an optional integer exit code (:cq 2).
(define (cquit . args)
    (helix.cquit args))

(provide cquit!)

;;@doc
;;Force quit with exit code (default 1) ignoring unsaved changes. Accepts an optional integer exit code (:cq! 2).
(define (cquit! . args)
    (helix.cquit! args))

(provide theme)

;;@doc
;;Change the editor theme (show current theme if no name specified).
(define (theme . args)
    (helix.theme args))

(provide yank-join)

;;@doc
;;Yank joined selections. A separator can be provided as first argument. Default value is newline.
(define (yank-join . args)
    (helix.yank-join args))

(provide clipboard-yank)

;;@doc
;;Yank main selection into system clipboard.
(define (clipboard-yank . args)
    (helix.clipboard-yank args))

(provide clipboard-yank-join)

;;@doc
;;Yank joined selections into system clipboard. A separator can be provided as first argument. Default value is newline.
(define (clipboard-yank-join . args)
    (helix.clipboard-yank-join args))

(provide primary-clipboard-yank)

;;@doc
;;Yank main selection into system primary clipboard.
(define (primary-clipboard-yank . args)
    (helix.primary-clipboard-yank args))

(provide primary-clipboard-yank-join)

;;@doc
;;Yank joined selections into system primary clipboard. A separator can be provided as first argument. Default value is newline.
(define (primary-clipboard-yank-join . args)
    (helix.primary-clipboard-yank-join args))

(provide clipboard-paste-after)

;;@doc
;;Paste system clipboard after selections.
(define (clipboard-paste-after . args)
    (helix.clipboard-paste-after args))

(provide clipboard-paste-before)

;;@doc
;;Paste system clipboard before selections.
(define (clipboard-paste-before . args)
    (helix.clipboard-paste-before args))

(provide clipboard-paste-replace)

;;@doc
;;Replace selections with content of system clipboard.
(define (clipboard-paste-replace . args)
    (helix.clipboard-paste-replace args))

(provide primary-clipboard-paste-after)

;;@doc
;;Paste primary clipboard after selections.
(define (primary-clipboard-paste-after . args)
    (helix.primary-clipboard-paste-after args))

(provide primary-clipboard-paste-before)

;;@doc
;;Paste primary clipboard before selections.
(define (primary-clipboard-paste-before . args)
    (helix.primary-clipboard-paste-before args))

(provide primary-clipboard-paste-replace)

;;@doc
;;Replace selections with content of system primary clipboard.
(define (primary-clipboard-paste-replace . args)
    (helix.primary-clipboard-paste-replace args))

(provide show-clipboard-provider)

;;@doc
;;Show clipboard provider name in status bar.
(define (show-clipboard-provider . args)
    (helix.show-clipboard-provider args))

(provide change-current-directory)

;;@doc
;;Change the current working directory.
(define (change-current-directory . args)
    (helix.change-current-directory args))

(provide show-directory-stack)

;;@doc
;;Show the directory stack as a <space> delimited string.
(define (show-directory-stack . args)
    (helix.show-directory-stack args))

(provide push-directory)

;;@doc
;;Save and then change the current directory.
(define (push-directory . args)
    (helix.push-directory args))

(provide pop-directory)

;;@doc
;;Remove the top entry from the directory stack, and cd to the new top directory..
(define (pop-directory . args)
    (helix.pop-directory args))

(provide show-directory)

;;@doc
;;Show the current working directory.
(define (show-directory . args)
    (helix.show-directory args))

(provide encoding)

;;@doc
;;Set encoding. Based on `https://encoding.spec.whatwg.org`.
(define (encoding . args)
    (helix.encoding args))

(provide character-info)

;;@doc
;;Get info about the character under the primary cursor.
(define (character-info . args)
    (helix.character-info args))

(provide reload)

;;@doc
;;Discard changes and reload from the source file.
(define (reload . args)
    (helix.reload args))

(provide reload-all)

;;@doc
;;Discard changes and reload all documents from the source files.
(define (reload-all . args)
    (helix.reload-all args))

(provide update)

;;@doc
;;Write changes only if the file has been modified.
(define (update . args)
    (helix.update args))

(provide lsp-workspace-command)

;;@doc
;;Open workspace command picker
(define (lsp-workspace-command . args)
    (helix.lsp-workspace-command args))

(provide lsp-restart)

;;@doc
;;Restarts the given language servers, or all language servers that are used by the current file if no arguments are supplied
(define (lsp-restart . args)
    (helix.lsp-restart args))

(provide lsp-stop)

;;@doc
;;Stops the given language servers, or all language servers that are used by the current file if no arguments are supplied
(define (lsp-stop . args)
    (helix.lsp-stop args))

(provide tree-sitter-scopes)

;;@doc
;;Display tree sitter scopes, primarily for theming and development.
(define (tree-sitter-scopes . args)
    (helix.tree-sitter-scopes args))

(provide tree-sitter-highlight-name)

;;@doc
;;Display name of tree-sitter highlight scope under the cursor.
(define (tree-sitter-highlight-name . args)
    (helix.tree-sitter-highlight-name args))

(provide tree-sitter-layers)

;;@doc
;;Display language names of tree-sitter injection layers under the cursor.
(define (tree-sitter-layers . args)
    (helix.tree-sitter-layers args))

(provide debug-start)

;;@doc
;;Start a debug session from a given template with given parameters.
(define (debug-start . args)
    (helix.debug-start args))

(provide debug-remote)

;;@doc
;;Connect to a debug adapter by TCP address and start a debugging session from a given template with given parameters.
(define (debug-remote . args)
    (helix.debug-remote args))

(provide debug-eval)

;;@doc
;;Evaluate expression in current debug context.
(define (debug-eval . args)
    (helix.debug-eval args))

(provide vsplit)

;;@doc
;;Open the file in a vertical split.
(define (vsplit . args)
    (helix.vsplit args))

(provide vsplit-new)

;;@doc
;;Open a scratch buffer in a vertical split.
(define (vsplit-new . args)
    (helix.vsplit-new args))

(provide hsplit)

;;@doc
;;Open the file in a horizontal split.
(define (hsplit . args)
    (helix.hsplit args))

(provide hsplit-new)

;;@doc
;;Open a scratch buffer in a horizontal split.
(define (hsplit-new . args)
    (helix.hsplit-new args))

(provide tutor)

;;@doc
;;Open the tutorial.
(define (tutor . args)
    (helix.tutor args))

(provide goto)

;;@doc
;;Goto line number.
(define (goto . args)
    (helix.goto args))

(provide set-language)

;;@doc
;;Set the language of current buffer (show current language if no value specified).
(define (set-language . args)
    (helix.set-language args))

(provide set-option)

;;@doc
;;Set a config option at runtime.
;;For example to disable smart case search, use `:set search.smart-case false`.
(define (set-option . args)
    (helix.set-option args))

(provide toggle-option)

;;@doc
;;Toggle a config option at runtime.
;;For example to toggle smart case search, use `:toggle search.smart-case`.
(define (toggle-option . args)
    (helix.toggle-option args))

(provide get-option)

;;@doc
;;Get the current value of a config option.
(define (get-option . args)
    (helix.get-option args))

(provide sort)

;;@doc
;;Sort ranges in selection.
(define (sort . args)
    (helix.sort args))

(provide reflow)

;;@doc
;;Hard-wrap the current selection of lines to a given width.
(define (reflow . args)
    (helix.reflow args))

(provide tree-sitter-subtree)

;;@doc
;;Display the smallest tree-sitter subtree that spans the primary selection, primarily for debugging queries.
(define (tree-sitter-subtree . args)
    (helix.tree-sitter-subtree args))

(provide config-reload)

;;@doc
;;Refresh user config.
(define (config-reload . args)
    (helix.config-reload args))

(provide config-open)

;;@doc
;;Open the user config.toml file.
(define (config-open . args)
    (helix.config-open args))

(provide config-open-workspace)

;;@doc
;;Open the workspace config.toml file.
(define (config-open-workspace . args)
    (helix.config-open-workspace args))

(provide log-open)

;;@doc
;;Open the helix log file.
(define (log-open . args)
    (helix.log-open args))

(provide insert-output)

;;@doc
;;Run shell command, inserting output before each selection.
(define (insert-output . args)
    (helix.insert-output args))

(provide append-output)

;;@doc
;;Run shell command, appending output after each selection.
(define (append-output . args)
    (helix.append-output args))

(provide pipe)

;;@doc
;;Pipe each selection to the shell command.
(define (pipe . args)
    (helix.pipe args))

(provide pipe-to)

;;@doc
;;Pipe each selection to the shell command, ignoring output.
(define (pipe-to . args)
    (helix.pipe-to args))

(provide run-shell-command)

;;@doc
;;Run a shell command
(define (run-shell-command . args)
    (helix.run-shell-command args))

(provide reset-diff-change)

;;@doc
;;Reset the diff change at the cursor position.
(define (reset-diff-change . args)
    (helix.reset-diff-change args))

(provide clear-register)

;;@doc
;;Clear given register. If no argument is provided, clear all registers.
(define (clear-register . args)
    (helix.clear-register args))

(provide set-register)

;;@doc
;;Set contents of the given register.
(define (set-register . args)
    (helix.set-register args))

(provide redraw)

;;@doc
;;Clear and re-render the whole UI
(define (redraw . args)
    (helix.redraw args))

(provide move)

;;@doc
;;Move the current buffer and its corresponding file to a different path
(define (move . args)
    (helix.move args))

(provide move!)

;;@doc
;;Move the current buffer and its corresponding file to a different path creating necessary subdirectories
(define (move! . args)
    (helix.move! args))

(provide yank-diagnostic)

;;@doc
;;Yank diagnostic(s) under primary cursor to register, or clipboard by default
(define (yank-diagnostic . args)
    (helix.yank-diagnostic args))

(provide read)

;;@doc
;;Load a file into buffer
(define (read . args)
    (helix.read args))

(provide echo)

;;@doc
;;Prints the given arguments to the statusline.
(define (echo . args)
    (helix.echo args))

(provide noop)

;;@doc
;;Does nothing.
(define (noop . args)
    (helix.noop args))

(provide workspace-trust)

;;@doc
;;Allow language servers and local config for the current workspace.
(define (workspace-trust . args)
    (helix.workspace-trust args))

(provide workspace-untrust)

;;@doc
;;Revoke the current workspace's trust grant or exclusion.
(define (workspace-untrust . args)
    (helix.workspace-untrust args))

(provide workspace-exclude)

;;@doc
;;Mark the current workspace as never-prompt. Never prompts for trust again.
(define (workspace-exclude . args)
    (helix.workspace-exclude args))
