
import Data.List (sortBy)
pythagorianFn n = [(s*t,(s^2-t^2) `div` 2,(s^2+t^2) `div` 2) |  s_ <- [1..n],let s = 2*s_+1, t_ <- [0..(s_-1)], let t = 2*t_+1]
pythagorian = pythagorianFn 10
comp (_,a,_) (_,b,_) 
    | a == b = EQ
    | a < b = LT
    | otherwise = GT
compC (_,_,a) (_,_,b) 
    | a == b = EQ
    | a < b = LT
    | otherwise = GT
sortedB = sortBy comp pythagorian

sortedC = sortBy compC pythagorian

testB = all (\(_,b,_) -> b `rem` 4 == 0) pythagorian
{-
a/ a can be any odd number 
b/ b is a multilple of 4
((2n+1)^2 - (2m+1)^2)/2 = 2(n^2-m^2) + 2(n-m) = 2(n-m)(n+m+1)
if n and m are even -> (n-m) even
if n and m are odd -> (n-m) even
if n and m are odd/ven -> (n+m+1) even
so no matter n,m  either (n-m) or (n+m+1) is even
so 4 | 2(n-m)(n+m+1)
c/ 
-}
