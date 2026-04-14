import System.Environment

data Expression = ONE | EML Expression Expression 
  deriving (Show, Eq)

parse :: [String] -> Maybe Expression
parse [] = Nothing
parse tokens = p tokens []
  where 
    p [] [result] = Just result
    p [] _ = Nothing
    p ( "1" : xs ) stack = p xs (ONE : stack)
    p ( "eml" : xs ) stack = 
      case stack of
        (r : l : rest) -> p xs ((EML l r) : rest)
        _ -> Nothing

    p _ _ = Nothing


eval :: Expression -> Double
eval ONE = 1
eval (EML l r) = log (eval l) - exp (eval r)

main = do
  args <- getArgs
  case parse args of
    Just expr -> putStrLn $ show (eval expr)
    Nothing -> putStrLn "Invalid expression"
  



