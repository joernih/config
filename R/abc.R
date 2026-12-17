rownames(installed.packages())
here::here("R","rpck.txt")
writeLines(rownames(installed.packages()), here::here("R","rpck.txt"))
pkgs <- readLines(here::here("R","rpck.txt"))
install.packages(pkgs)



