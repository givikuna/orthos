#!/usr/bin/env -S sbcl --script

(defun read-file (p)
  (with-open-file (s p)
    (let ((buf (make-string (file-length s))))
      (subseq buf 0 (read-sequence buf s)))))

(defun write-file (p str)
  (with-open-file (s p :direction :output :if-exists :supersede)
    (write-string str s)))

(defun parse-ver (s)
  (loop for i = 0 then (1+ j)
        for j = (position #\. s :start i)
        collect (parse-integer s :start i :end j)
        while j))

(defun ver> (a b)
  (do ((xs (parse-ver a) (cdr xs))
       (ys (parse-ver b) (cdr ys)))
      ((and (null xs) (null ys)) nil)
    (let ((x (or (car xs) 0))
          (y (or (car ys) 0)))
      (when (/= x y) (return (> x y))))))

(let* ((pkg (read-file "package.json"))
       (k   (search "\"version\"" pkg))
       (q1  (1+ (position #\" pkg :start (position #\: pkg :start (+ k 9)))))
       (q2  (position #\" pkg :start q1))
       (pv  (subseq pkg q1 q2))
       (fv  (string-trim '(#\Space #\Tab #\Newline #\Return) (read-file ".version")))
       (ver (if (ver> fv pv) fv pv)))
  (write-file ".version" ver)
  (unless (string= pv ver)
    (write-file "package.json"
                (concatenate 'string (subseq pkg 0 q1) ver (subseq pkg q2))))
  (format t "Synced version: ~A~%" ver))
