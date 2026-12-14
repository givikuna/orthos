export flip = (f, x, y) --> f y, x

export memoize = (f) -->
    cache = {}
    (...args) ->
        if args[0] in cache then return cache[args[0]]
        res = f args[0]
        cache[n] = res
        res

export noop = -> null; return

export id = -> it

export before = (before-func, func) -->
    (...args) ->
        before-func!
        func ...args

export after = (func, after-func) -->
    (...args) ->
        result = func ...args
        after-func!
        result

export throttle = (delay, func) -->
    last-time = 0
    (...args) ->
        current-time = Date.now!
        if (current-time - last-time) >= delay then do
            func.apply this, args
            last-time := current-time
        return

export debounce = (delay, func) -->
    timeout-id = null
    (...args) ->
        clear-timeout timeout-id
        timeout-id := set-timeout do
            -> func ...args
            delay
        return

export lazy = (f) -->
    evaluated = no
    result = null
    (...args) ->
        if not evaluated
            result := func ...args
            evaluated := yes
        result
