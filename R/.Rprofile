options(browser = "zen-browser")  # or "chrome", "safari", "xdg-open" on Linux
options(editor="nvim")
Sys.setenv(GROQ_API_KEY =Sys.getenv("GROQ_API_KEY"))
Sys.setenv(OPENAI_API_KEY =Sys.getenv("OPENAI_API_KEY"))
Sys.setenv(GEMINI_API_KEY =Sys.getenv("GEMINI_API_KEY"))
Sys.setenv(PERPLEXITY_API_KEY=Sys.getenv("PERPLEXITY_API_KEY"))
Sys.setenv(ANTHROPIC_API_KEY=Sys.getenv("ANTHROPIC_API_KEY"))
#Sys.getenv("GROQ_API_KEY")
#Sys.getenv("OPENAI_API_KEY")
#Sys.getenv("GEMINI_API_KEY")
#Sys.getenv("ANTHROPIC_API_KEY")
###############################################################################################################
local({
  r <- getOption("repos")
  r["CRAN"] <- "https://cran.uib.no/"
  options(repos = r)
})
bp <- function(path=rprojroot::find_rstudio_root_file()){
   setwd(path)
   devtools::document()
   system(paste0('cd ',path,'; R CMD INSTALL --preclean --no-multiarch --with-keep.source .'))
}
#library(HomepageJIH)
#"source("/home/joernih/HomepageJIH/R/ai.R")
#pwd <- system('echo $HOME')
#nzchar(Sys.getenv("ANTHROPIC_API_KEY"))
#provider <- "anthropic"
## provider <- "openai"
## provider <- "google_gemini"
#chat <- ellmer::chat(provider)
#chat$chat("Explain CAPM.")









