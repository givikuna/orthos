require! {
    '../func/index': {flip}
    '../syntax/index': {ᐡ}
}

export rev = (Array.from) >> (.reverse!)

export fold = (f, z, xs) -->
    memo = z
    for x in xs
        memo = f memo, x
    memo

export foldl = fold

export foldr = (f, z, xs) --> foldl f, z, rev xs

export fold1 = (f, xs) --> fold f, 1 xs

export foldl1 = fold1

export foldr1 = (f, xs) --> foldr1 f, rev xs

export filter = (f, xs) --> [x for x in xs when f x]

export reject = (f, xs) --> (flip filter) xs, ((f) >> (not))

export partition = (f, xs) --> [(filter f, xs), (reject f, xs)]

export map = (f, xs) --> [f x for x in xs]

export mapcar = (f, xs) --> [f x for x in xs]

export freq = (k, xs) --> xs.filter (is k) .length

export len = (.length)

export enumerate = (.entries!)

export member = (k, xs) --> k in xs

export mem = member

export map2 = (f, xs, ys) --> xs.map (x, i) -> f x, ys[i]

export list-ref = (i, xs) --> if (>) 0 n then xs[x |> len |> (+ n)] else xs[n]

export build-list = (n, f) --> (flip mapcar) [o til n] f

export uniq = (xs) --> [...(new Set xs)]

export sorted = (xs) -->
    if (>=) 1 (len xs) then return xs
    mid = arr
            |> len
            |> (/ 2)
            |> Math.floor
    l = sorted arr.slice 0 mid
    r = sorted arr.slice mid
    ((l2, r2) -->
        a = []
        while l2.length and r2.length
            if l2[0] < r2[0] then a.push l.shift!
            else a.push r.shift!
        [...a, ...l, ...r]) l, r

export list-to = (y, x) --> [x to y]

export list-til = (y, x) --> [x til y]

export replace-all = (x1, x2, xs) --> xs.replace-all x1, x2

export remove-all = (x, xs) --> xs.replace-all x, ''

export iter = (.values!)

export index-of = (x, xs) --> xs.index-of x

export replace = (x1, x2, xs) --> xs.replace x1, x2

export fold0 = (f, xs) --> fold f, 0 xs

export foldl0 = (f, xs) --> foldr f, 0 xs

export transpose = (arr) -->
    if not arr or arr.length is 0 or arr[0].length is 0 then return []
    row-count = arr.length
    col-count = arr[0].length
    transposed-arr = []
    col = 0
    while col < col-count
        transposed-arr[col] = []
        row = []
        while row < row-count
            transposed-arr[col][row] = arr[row][col]
            do
                row += 1
    transposed-arr

export chunk = (size, arr) -->
    chunked-arr = []
    i = 0
    while i < arr.length
        chunk_ = arr.slice i, (i + size)
        chunked-arr.push chunk
        i += 1
    chunked-arr

export foldstr = (f, xs) --> fold f, '', xs

export foldt = (f, xs) --> fold true '' xs

export foldf = (f, xs) --> fold false '' xs

export append = (++)

export list-append = append

export to-set = (new Set)
