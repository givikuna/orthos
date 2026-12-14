export str = (s) -->
    if typeof! s is \Array or Array.is-array s or s instanceof Array
        JSON.stringify s
    else if typeof s is \boolean
        s |> (--> if it then true else false)
    else if typeof s is \null
        \null
    else if typeof s is \undefined
        \undefined
    else
        String s

export int = --> if typeof it is \number then Math.floor it else Math.floor Number it

export bool = Boolean
