#Create a function in R that takes in one input of a DNA sequence that is 
# supplied as a single string. The function should return the percentage of 
# bases that are G or C as a number. 
gc_content <- function(dna_sequence) {
    g_count <- sum(dna_sequence == "G")
    c_count <- sum(dna_sequence == "C")
    total_bases <- length(dna_sequence)
    if (total_bases == 0) {
        return(0)
    }
    return(((g_count + c_count) / total_bases) * 100)
}

# Example usage

# read the DNA sequence from a local file
dna_seq <- readLines("sequence.txt")

#Remove the identifiers and concatenate the sequence into a single string
dna_seq_str <- paste(dna_seq[!grepl("^>", dna_seq)], collapse = "")

gc_percentage <- gc_content(strsplit(dna_seq_str, "")[[1]])
gc_percentage

#Q: What does strsplit() do?
#A: The `strsplit()` function in R is used to split a string into substrings 
#based on a specified delimiter. In the context of the provided code, 
#`strsplit(dna_seq_str, "")` splits the DNA sequence string into individual 
#characters (bases) by using an empty string as the delimiter. This results 
#in a list where each element is a single character from the original string. 
#The `[[1]]` is then used to extract the first element of the list, which is 
#a vector of individual bases (A, T, G, C) from the DNA sequence.
