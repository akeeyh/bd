cat("enter a number")
word <- readLines("stdin",n=1)
word <- tolower(word)
revword <- paste(rev(strsplit(word,"")[[1]]),collapse="")
if(word==revword){
	cat(word,"is a paliandrome\n")
}else
{
cat(word,"is not paliandrome\n")
}
