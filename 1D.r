pass = readline("Enter password: ")
num <- "[1-9]"
spec <- "[!@#$%^&*(){}/-_.,<>]"


cat("Passwod Length: ",nchar(pass))
cat("\nUppercase Version: ",toupper(pass))
cat("\ncontains Number: ",grepl(num,pass))
cat("\nContains Special Character: ",grepl(spec,pass))
