;; src/main.lisp

(in-package :cl-user)

(defpackage :lisp-timer
  (:use :cl)
  (:export :with-timer))

(in-package :lisp-timer)

(defmacro with-timer (name &body body)
  "Executes the BODY and prints the time taken for execution.
Preserves all return values, including multiple values."

  (let ((start-time-var (gensym))
        (end-time-var (gensym))
        (results-var (gensym)))
    `(let ((,start-time-var (get-internal-real-time))
           (,results-var (multiple-value-list (progn ,@body))))
       (let* ((,end-time-var (get-internal-real-time))
              (time-in-seconds (/ (- ,end-time-var ,start-time-var)
                                  (float internal-time-units-per-second))))
         (format t "~%--- Timer Report ---~%")
         (format t "Task: ~A~%" ,name)
         (format t "Time elapsed: ~3$ seconds~%" time-in-seconds)
         (format t "--------------------~%"))
       (values-list ,results-var))))