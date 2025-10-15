rock_paper_scissors <- function() {
  choices <- c("rock", "paper", "scissors")
  
  user_choice <- tolower(readline(prompt = "Choose rock, paper, or scissors: "))

  if (!(user_choice %in% choices)) {
    cat("Invalid choice. Please choose rock, paper, or scissors.\n")
    return()
  }
  
  # AI randomly selects a move
  ai_choice <- sample(choices, 1)
  cat("AI chose:", ai_choice, "\n")
  
  if (user_choice == ai_choice) {
    cat("It's a tie!\n")
  } else if (
    (user_choice == "rock"     && ai_choice == "scissors") ||
    (user_choice == "paper"    && ai_choice == "rock")     ||
    (user_choice == "scissors" && ai_choice == "paper")
  ) {
    cat("You win!\n")
  } else {
    cat("AI wins!\n")
  }
}
rock_paper_scissors()