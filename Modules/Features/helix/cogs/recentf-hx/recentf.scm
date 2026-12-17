(require "helix/editor.scm")
(require "helix/misc.scm")

(provide refresh-files
         flush-recent-files
         recentf-open-files
         recentf-snapshot
         get-recent-files
         set-recent-file-location!)

(define MAX-FILE-COUNT 40)

(define RECENTF-FILE ".helix/recent-files.txt")

(define ENABLED #f)

(define (set-recent-file-location! path)
  (set! RECENTF-FILE path))

(define (has-jj-dir?)
  (and (path-exists? ".jj")
           (is-dir? ".jj")
           #t))

(define (read-recent-files)
  (if (has-jj-dir?)
      (begin
        (unless (path-exists? ".helix")
          (create-directory! ".helix"))
        (if (path-exists? RECENTF-FILE)
            (call-with-input-file RECENTF-FILE
              (lambda (f) (~> f read-port-to-string read!)))
            '()))
      '()))

(define *recent-files* (read-recent-files))

(define (get-recent-files)
  *recent-files*)

(define (remove-duplicates lst)
  (define (remove-duplicates-via-hash lst accum set)
    (cond
      [(null? lst) accum]
      [else
       (let ([elem (car lst)])
         (if (hashset-contains? set elem)
             (remove-duplicates-via-hash (cdr lst) accum set)
             (remove-duplicates-via-hash (cdr lst) (cons elem accum) (hashset-insert set elem))))]))

  (reverse (remove-duplicates-via-hash lst '() (hashset))))

(define (refresh-files)
  (let* ([document-ids (editor-all-documents)]
         [currently-opened-files
          (filter string? (map (lambda (doc-id) (editor-document->path doc-id)) document-ids))])

    (let* ([full-list (append currently-opened-files *recent-files*)]
           [deduped (remove-duplicates full-list)])

      (set! *recent-files* (take deduped MAX-FILE-COUNT)))))

(define (flush-recent-files)
  (when (and (has-jj-dir?)
             (path-exists? ".helix")
             (path-exists? RECENTF-FILE))
    (call-with-port (open-output-file RECENTF-FILE #:exists 'truncate)
                    (lambda (output-file)
                      (map (lambda (line)
                             (when (string? line)
                               (write-line! output-file line)))
                           *recent-files*)))))

(define (helix-picker! pick-list)
  (push-component! (picker pick-list)))

;;@doc
;; Recent Files Picker
(define (recentf-open-files)
  (helix-picker! *recent-files*))

;; Runs every 2 minutes, and snapshots the visited files
(define (recentf-snapshot)
  (refresh-files)
  (flush-recent-files)

  (enqueue-thread-local-callback-with-delay (* 1000 60 2) recentf-snapshot))
