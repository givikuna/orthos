export lower = (.to-lower-case!)

export upper = (.to-upper-case!)

export supertrim = (.replace /\r?\n|\r/g '') >> (.trim!)

export string-append = (s1, s2) --> s1 + s2

export title = (s) --> s
                        |> (.char-at 0)
                        |> upper
                        |> (+ s.slice 1)

export is-numeric = /^[-+]?\d+(\.\d+)?$/.test

export charcode = (.char-code-at 0)

export trim-start = (.trim-start!)

export trim-end = (.trim-end!)
