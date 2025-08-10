#lang racket

;; To use shift and reset
(require racket/control)

;; Define atom? as it's used in the book: not a pair and not the empty list.
(define (atom? x)
  (and (not (pair? x)) (not (null? x))))

;; The 'walk' function traverses the S-expression 'l'.
;; 'k-exit' is the escape function to call when the traversal is fully complete.
(define (walk l k-exit)
  (cond
    [(null? l) (k-exit)] ; Traversal of this branch is done.
    [(atom? (car l))
     ;; Found an atom.
     ;; 1. 'shift' captures the continuation up to the 'reset' and binds it to 'k'.
     ;;    'k' is now a function representing the rest of the 'walk' computation.
     ;; 2. The body of the shift, (list (car l) k), is evaluated.
     ;; 3. The result of this body becomes the return value of the entire 'reset' expression.
     (shift k (list (car l) k))
     ;; When the continuation 'k' is later invoked, execution resumes here.
     ;; We continue walking the rest of the list.
     (walk (cdr l) k-exit)]
    [else
     ;; It's a list. We must walk the 'car' first.
     ;; The escape continuation for the 'car' is a function that will then walk the 'cdr'.
     (walk (car l) (lambda () (walk (cdr l) k-exit)))]))

;; The main function to check for two identical atoms in a row.
(define (two-in-a-row*? l)
  ;; 'check-loop' is our main consumer loop.
  ;; It takes the previous atom and the continuation 'k' which will produce the next item.
  (define (check-loop prev-atom k)
    ;; To resume the producer, we call the continuation 'k' inside a new 'reset' block.
    ;; The value passed to 'k' (here #f) is what the 'shift' expression evaluates to
    ;; when it resumes.
    (let ([result (reset (k #f))])
      (cond
        ;; If the result is the end sentinel, the stream is exhausted. No match found.
        [(eq? result 'end-of-stream) #f]
        [else
         (let ([next-atom (car result)]
               [next-k (cadr result)])
           (if (eq? prev-atom next-atom)
               #t ; We found a match!
               ;; No match, continue the loop with the new values.
               (check-loop next-atom next-k)))])))

  ;; This is the initial call to start the process.
  (let ([initial-result (reset (walk l (lambda () 'end-of-stream)))])
    (cond
      ;; If the initial result is the end sentinel, the list had no atoms.
      [(eq? initial-result 'end-of-stream) #f]
      [else
       ;; Otherwise, start the checking loop with the first atom and first continuation.
       (let ([first-atom (car initial-result)]
             [first-k (cadr initial-result)])
         (check-loop first-atom first-k))])))


;; --- Examples ---

(displayln "Running examples with shift/reset:")

;; Example from page 177: #t
;; l is (((food) ()) (((food))))
(printf "Input: '(((food) ()) (((food)))) -> Expected: #t -> Actual: ~a\n"
        (two-in-a-row*? '(((food) ()) (((food))))))

;; Example: #f
(printf "Input: '(a b (c d) e) -> Expected: #f -> Actual: ~a\n"
        (two-in-a-row*? '(a b (c d) e)))

;; Example: #t
(printf "Input: '(a (b b) c) -> Expected: #t -> Actual: ~a\n"
        (two-in-a-row*? '(a (b b) c)))

;; Example: #f, checks across list boundaries
(printf "Input: '((a) b) -> Expected: #f -> Actual: ~a\n"
        (two-in-a-row*? '((a) b)))

;; Example: #t, atoms are consecutive even if in different sub-lists
(printf "Input: '(a ((b) b) c) -> Expected: #t -> Actual: ~a\n"
        (two-in-a-row*? '(a ((b) b) c)))

;; Example: An empty list should be #f
(printf "Input: '() -> Expected: #f -> Actual: ~a\n"
        (two-in-a-row*? '()))

;; Example: A list with no atoms should be #f
(printf "Input: '((() ())) -> Expected: #f -> Actual: ~a\n"
        (two-in-a-row*? '((() (())))))
