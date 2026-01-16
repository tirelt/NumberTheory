triangle n = (n+1) * n `div` 2
square n = n ^ 2

triandularSquare = take 10 [a | a <- map triangle [1..1000],b <- map square [1..1000], a == b]

isPrime n 
    | n <= 1 || even n = False 
    | otherwise = not $ any (\d -> n `rem` d == 0) divisors
    where 
        limit = floor . sqrt . fromIntegral $ n
        divisors = [2..limit]

triandularSquareVal = take 10 [(a,b,c) | b <- [1..1000],c <- [1..1000], a <- [triangle b], a == square c]
        

{-
1,36,1225,41616

1 = 1
36 = 2^2 * 3^2
1225 = 5^2 * 7^2
41616 = 2^4 * 3^2 * 17^2
-}