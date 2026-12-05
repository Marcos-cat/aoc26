incAt i xs = [x + (if ix == i then 1 else 0) | (ix, x) <- zip [0 ..] xs]

pushAt i x xss = [xs ++ (if ix + 1 == i then [x] else []) | (ix, xs) <- zip [0 ..] xss]

parse input = map read (lines input) :: [Int]

count ids = foldr incAt (replicate 1000 0) ids

pushHelper (id, ct) ids = pushAt ct id ids

bucket cts = foldr (pushHelper) (replicate (maximum cts) []) (zip [0 ..] cts)

sort = concat . bucket . count

solve f = product . (take 3) . f . sort . parse

(part1, part2) = (solve id, solve reverse)

main :: IO ()
main = do
  input <- readFile "input.txt"
  print (part1 input, part2 input)
