require! {
    'child_process': {exec_sync},
    'prelude-ls'   : {flip}
}

exports <<< require './io/index'

len = (.length)

export cond = (...conditions) ->
    for condition in conditions
        if (is) true condition[0]
            if condition[1] instanceof Function
                return condition[1]!
            else
                return condition[1]
    if (is) \else conditions[conditions.length - 1]
        return conditions[conditions.length - 1][1]
    null

export sleep = ( amount, type = \milliseconds ) ->
    multiplier = do ->
        if type is \seconds then return 1000
        if type is \hours then return 3600000
        if type is \days then return 86400000
        return 1
    start = new Date!get-time!
    while (new Date!get-time! - start) < (multiplier * amount)
        null
    return

export lambda = (f) -> (...args) -> f ...args

export fn = lambda

export λ = lambda

export exec = exec_sync

export ƒ = lambda

export ǀ = (.length)

export ǁ = Math.abs

export Δ = (xs, ys) -->
    const list-mod = require '../util/list'
    uniq = list-mod.uniq

    uniq (++) [x for x in ^^xs when x not in ^^ys] [y for y in ^^ys when y not in ^^xs]

export ϵ = (x, xs) --> x in ^^xs

export ᐡ = do
    const list-mod = require '../util/list'
    uniq = list-mod.uniq

    (++) >> uniq

export ᑦ = (xs, ys) -->
    const list-mod = require '../util/list'
    uniq = list-mod.uniq

    xsu = uniq xs
    ysu = uniq ys
    ϵ on [(x `ϵ` ysu) for x in xsu]

export ᐣ = flip ᑦ

export Ø = len >> (< 1)
