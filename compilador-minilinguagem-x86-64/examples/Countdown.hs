module Main where

import Data.Int (Int32)

countdown :: Int32 -> Int32
countdown c
    | c > 0     = countdown (c - 1)
    | otherwise = c

result :: Int32
result =
    let a = 3
        b = 5
    in countdown (a + b)

main :: IO ()
main = print result
