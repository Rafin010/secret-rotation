;; secret-rotation — Secret rotation planner.
(define (normalize tokens)
  (if (null? tokens) ""
      (string-append (car tokens)
                     (if (null? (cdr tokens)) "" " ")
                     (normalize (cdr tokens)))))

(define tokens (let loop ((line (read-line)) (acc '()))
                 (if (eof-object? line)
                     (reverse acc)
                     (loop (read-line) (cons line acc)))))
(display "project=secret-rotation status=ready lines=")
(display (length tokens))
(newline)
