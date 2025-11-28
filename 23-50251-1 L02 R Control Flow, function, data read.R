x <- 10
if (x > 5) {
  print("x is greater than 5")
}
x <- 3
if (x > 5) {
  print("x is greater than 5")
} else {
  print("x is 5 or less")
}
score <- 75
if (score >= 90) {
  print("Grade A")
} else if (score >= 80) {
  print("Grade B")
} else if (score >= 70) {
  print("Grade C")
} else {
  print("Grade F")
}
for (i in 1:5) {
  print(paste("Iteration", i))
}
#repeat Loop (with break)
i <- 1
repeat {
  print(i)
  i <- i + 1
  if (i > 5) break
}
#next Statement (skip to next iteration)
for (i in 1:5) {
  if (i == 3) next
  print(i)
}
#break Statement (exit the loop)
for (i in 1:5) {
  if (i == 4) break
  print(i)
}
#mean()
numbers <- c(10, 20, 30, 40, 50)
mean(numbers)  # Output: 30
sum(numbers)  # Output: 150
length(numbers)  # Output: 5
#round()
pi_val <- 3.14159
round(pi_val, 2)  # Output: 3.14
paste("Hello", "World")  # Output: "Hello World"
#Simple function to add two numbers
add_numbers <- function(a, b) {
  return(a + b)
}

add_numbers(5, 3)  # Output: 8
#Function to check if a number is even
is_even <- function(x) {
  if (x %% 2 == 0) {
    return(TRUE)
  } else {
    return(FALSE)
  }
}

is_even(4)  # Output: TRUE
#Function with default parameter
greet <- function(name = "User") {
  paste("Hello", name)
}

greet()         # Output: "Hello User"
greet("Abir")   # Output: "Hello Abir"
#Anonymous (Lambda) Function with sapply()
numbers <- 1:5
squared <- sapply(numbers, function(x) x^2)
print(squared)  # Output: 1 4 9 16 25
#Reading a CSV File
data <- read.csv("E:\\Download\\Copy of Titanic - Modified.csv")
head(data)  # View the first few rows
#Reading a Text File (tab-delimited)
data <- read.table("E:\\Download\\employees.txt")
head(data)
#Reading Data from a URL
url <- "https://raw.githubusercontent.com/uiuc-cse/data-fa14/gh-pages/data/iris.csv"
data <- read.csv(url)
head(data)
#Exercise 1
score <- 82
if (score >= 90) {
  print("Excellent")
} else if (score >= 75) {
  print("Good")
} else if (score >= 50) {
  print("Pass")
} else {
  print("Fail")
}
#Exercise 2
numbers <- 1:10
for (i in numbers) {
  print(i^2)
}
#Exercise 3
count <- 1
while (count < 20) {
  if (count %% 2 == 0) {
    print(count)
  }
  count <- count + 1
}
#Exercise 4
multiply <- function(a, b) {
  return(a * b)
}

multiply(6, 4)
#Exercise 5
calculate_stats <- function(x) {
  result <- list(
    mean = mean(x),
    median = median(x),
    sd = sd(x)
  )
  return(result)
}

numbers <- c(10, 20, 30, 40, 50)
calculate_stats(numbers)
#Exercise 6
grade_result <- function(score) {
  if (score >= 90) {
    print("Grade A")
  } else if (score >= 75) {
    print("Grade B")
  } else if (score >= 50) {
    print("Grade C")
  } else {
    print("Grade F")
  }
}

grade_result(92)
grade_result(78)
grade_result(60)
grade_result(40)
#Exercise 7
data <- read.csv("E:\\Download\\students.csv")
head(data, 5)
str(data)