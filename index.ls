modules =
    * './dist/func/index'
    * './dist/macro/index'
    * './dist/math/index'
    * './dist/physics/index'
    * './dist/syntax/index'
    * './dist/util/hash'
    * './dist/util/list'
    * './dist/util/string'
    * './dist/util/types'

for mod in modules
    exports <<< require mod
