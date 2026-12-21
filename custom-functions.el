;;; -*- lexical-binding: t; -*-

;; a little bunch of custom functions made for my own use

(defun insert-char-at (position char)
  :doc "Place a character at a specific position"
  (save-excursion
    (goto-char position)
    (insert char)))

(defun surround-thing-with (a b thing)
  (let ((bounds (bounds-of-thing-at-point thing)))
    (insert-char-at (cdr bounds) b)
    (insert-char-at (car bounds) a)))

(defun surround-word-with-quotes ()
  (surround-word-with "\"" "\""))

(defun surround-word-with-parens ()
  (surround-word-with "(" ")"))

(defun surround-word-with-square-brackets ()
  (surround-word-with "[" "]"))

(defun surround-word-with-triangle-brackets ()
  (surround-word-with "<" ">"))

(defun surround-word-with-braces ()
  (surround-word-with "{" "}"))
