require! {
    '../math/index': {
        E,
        recip,
    }
}

export G = 6.67384`E`-11

export earth-mass = 5.97219`E`24kg

export earth-radius = 6378100m

export ge = (G * earth-mass) / (earth-radius^2)

export elementary-charge = 1.602176634 `E` -19C

export gn = 9.807mpss

export g = gn

export C = 299792458mps # speed of light

export magnetic-constant = ((*) 4 Math.pi)`E`-7Hpm

export μ0 = magnetic-constant

export vacuum-permittivity = recip (μ0 * C^2)

export ε0 = vacuum-permittivity

export Ke = recip (4 * Math.pi * ε0)

export electron-mass = 9.1093837015`E`-31

export proton-mass = 1.67262192`E`-27

export me = electron-mass

export mp = proton-mass

export mα = (*) 4 proton-mass

export alpha-particle-mass = mα

export Qα = (*) 2 elementary-charge

export alpha-particle-charge = Qα
