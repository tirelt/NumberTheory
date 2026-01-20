
pythagorianFn n = [(s*t,(s^2-t^2) `div` 2,(s^2+t^2) `div` 2) |  s_ <- [1..n],let s = 2*s_+1, t_ <- [0..(s_-1)], let t = 2*t_+1]

pythagorian = pythagorianFn 100
c2greatera = filter (\(a,_,c)-> a + 2 == c) pythagorian

{-
(a + c) / 8  is a perfect square 
noting n the square root of this number
b = (a+c)/ (2*n) = 4 * n
we can prove than 8 | a + c = sum of two triangulare numbers 
-}