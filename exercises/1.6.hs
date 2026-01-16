{-
M is a triangular number if and only if 8M+1 is an odd square
N is a odd number if and only if N-1/8 is triangular number
-}
triangle n = (n+1) * n `div` 2
triangles = take 10 $ map triangle [1..]

oddSquares = take 10 $ filter odd $ [(^2)] <*> [1..]