#List of required packages
packages <- c("rvest", "stringr")

# Install any packages that are not already installed
installed_packages <- rownames(installed.packages())
for (pkg in packages) {
  if (!(pkg %in% installed_packages)) {
    install.packages(pkg)
  }
  library(pkg, character.only = TRUE)
}
# Define the URL of the page to scrape
url <- "https://www.prothomalo.com"

# Read the HTML from the URL
webpage <- read_html(url)
titles_raw <- webpage %>%
  html_nodes(".tilte-no-link-parent") %>%
  html_text2()
titles_raw

links <- webpage %>%
  html_nodes(".title-link") %>%
  html_attr("href")
links
excerpts <- webpage %>%
  html_nodes(".excerpt") %>%
  html_text2()

excerpts
published_times <- webpage %>%
  html_nodes("time.published-at, time.published-time") %>%
  html_text2()

published_times
# Create a data frame
news_df <- data.frame(
  Time = published_times[1:length(titles_raw)],
  Title = titles_raw,
  Link = links,
  Excerpt = excerpts[1:length(titles_raw)],   # align lengths
  stringsAsFactors = FALSE
)
# Display the first few rows of the data frame
head(news_df)
