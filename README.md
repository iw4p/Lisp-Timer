# lisp-timer

A simple Common Lisp macro for timing code execution blocks.

## Description

`lisp-timer` provides a `with-timer` macro that executes code and prints the time taken for execution. It preserves all return values, including multiple values, making it safe to use in any context.

## Installation

### Using Quicklisp

Add this repository to your `~/quicklisp/local-projects/` directory, then:

```lisp
(ql:quickload :lisp-timer)
```

### Manual Installation

Load the ASDF system directly:

```lisp
(asdf:load-system :lisp-timer)
```

## Usage

### Basic Example

```lisp
(use-package :lisp-timer)

(with-timer "simple calculation"
  (* 5 5))
```

Output:

```
--- Timer Report ---
Task: simple calculation
Time elapsed: 0.000 seconds
--------------------
```

### With Multiple Forms

```lisp
(with-timer "multiple operations"
  (let ((sum 0))
    (dotimes (i 1000000)
      (incf sum i))
    sum))
```

### Preserving Return Values

The macro preserves all return values:

```lisp
;; Single value
(let ((result (with-timer "addition" (+ 1 2))))
  (format t "Result: ~A~%" result))

;; Multiple values
(multiple-value-bind (a b c)
    (with-timer "multiple values" (values 1 2 3))
  (format t "Got: ~A, ~A, ~A~%" a b c))
```

### Timing Longer Operations

```lisp
(with-timer "sleep operation"
  (sleep 1)
  "done")
```

Output:

```
--- Timer Report ---
Task: sleep operation
Time elapsed: 1.005 seconds
--------------------
```

## Features

- **Simple API**: Just wrap your code in `with-timer`
- **Preserves return values**: Works seamlessly with single or multiple return values
- **Variable capture safe**: Uses `gensym` internally to prevent variable name conflicts
- **High precision**: Uses `get-internal-real-time` for accurate timing

## API

### `with-timer` (macro)

**Syntax:** `(with-timer name &body body)`

**Parameters:**

- `name`: A string identifier for the task being timed
- `body`: The code to execute and time

**Returns:** All values returned by `body` (preserves multiple values)

## License

MIT License

Copyright (c) 2025 Nima Akbarzadeh

## Author

Nima Akbarzadeh
