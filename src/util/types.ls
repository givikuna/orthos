export str = (s) -->
    if typeof! s is \Array or Array.is-array s or s instanceof Array
        JSON.stringify s
    else if typeof s is \boolean
        s |> ((b) --> if b then true else false)
    else if typeof s is \null
        \null
    else if typeof s is \undefined
        \undefined
    else
        String s

export int = (n) --> if typeof n is \number then Math.floor n else Math.floor Number n

export bool = Boolean
