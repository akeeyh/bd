cat(" enter a number")
num<-readLines("stdin",n=1)
fact<-1
if(num<0){
	cat("factorial doesnot exist for negative numbers")
}else if(num==0)
{
	cat("factorial of 0 is 1")
}else{
for(i in 1:num)
{
fact<-fact*i
}
cat("factorial of ",num,"is",fact,"\n")
} 
