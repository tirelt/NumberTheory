odds :: [Int]
odds = filter odd [1..]

sumOdds :: Int -> [Int]
sumOdds n = take n $ scanl (+) 0 odds

{-
SumOdds = n^2
sum even = 2 * (n/2) * (n/2 + 1) /2 
sum all = n * (n+1) /2
so sum odd = n^2 / 4 
the sum is over n/2 odd number so QED

-}