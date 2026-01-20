import Data.List (foldl')
import qualified Data.Map as M
pythagorianFn n = [(s*t,(s^2-t^2) `div` 2,(s^2+t^2) `div` 2) |  s_ <- [1..n],let s = 2*s_+1, t_ <- [0..(s_-1)], let t = 2*t_+1]

pythagorian = pythagorianFn 100

mapC = foldl' update M.empty pythagorian

update acc (_,_,c) = M.insertWith (+) c 1 acc
moreThan n = M.filter (>n) mapC 
