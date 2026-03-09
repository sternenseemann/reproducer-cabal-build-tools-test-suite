module Main (main) where

import System.Environment (getEnvironment)
import System.FilePath (isAbsolute)
import System.Directory (findExecutable)
import Data.Maybe (fromJust)
import System.Process

main :: IO ()
main = do
  print =<< filter (\(n, _) -> n == "PATH") <$> getEnvironment
  exec <- fromJust <$> findExecutable "build-tool"
  putStrLn $ exec ++ (if isAbsolute exec then " is" else " is not") ++ " absolute"
  _ <- createProcess (proc exec [])
  _ <- createProcess $ (proc exec []) { cwd = Just "./test" }
  pure ()
