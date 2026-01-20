import Data.List (sort,nub)

pythagorianFn n = [(s*t,(s^2-t^2) `div` 2,(s^2+t^2) `div` 2) |  s_ <- [1..n],let s = 2*s_+1, t_ <- [0..(s_-1)], let t = 2*t_+1]
pythagorian = pythagorianFn 100

cMinus2a :: [Integer]
cMinus2a = nub.sort $ map (\(a,_,c)-> 2*c - 2*a) pythagorian

{-
2c - 2a = (s-t)^2
so it it the square of a even number
-}
 