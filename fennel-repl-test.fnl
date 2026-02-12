(local fennel (require :fennel))

(fn do-nothing [] (+ 1 1))

(fn make-repl []
    (local env {})
    (local options {})
    (fn options.onValues [xs] (print (.. "repl-values: " (fennel.view xs))))
    (fn options.onError [errtype msg] (print (.. "repl-error: [" errtype "] " msg)))
    (var last-value nil)
    (fn options.readChunk []
        (io.read)
        (set last-value (coroutine.yield))
        last-value)
    ;     (let [input (coroutine.yield)]
    ;         (print input)
    ;         input))
    ;     (let [input (coroutine.yield)]
    ;         (if (input:find "^%s*$")
    ;             "nil\n" ; If we skip empty input, it confuses the client.
    ;             (.. input "\n"))))

    ; (set env.io {})
    ; (fn env.io.write [...]
    ;     (print (.. [...])))
    ; (fn env.io.read []
    ;     (print "need-input")
    ;     (coroutine.yield))
    ; (set options.env env)
    (fennel.repl options))
    ; (while true (do-nothing)))
    ; (while true (coroutine.yield)))

; (fennel.repl options)
(local repl (coroutine.wrap make-repl))
(repl nil)
(repl "(+ 1 2)")
(repl "(+ 1 3)")