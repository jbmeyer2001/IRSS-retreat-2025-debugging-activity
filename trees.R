Sys.setlocale("LC_COLLATE", "C")

parse_trees <- function() {
  setwd("C:/Users/jmeyer03/projects/debugging")
  rows = strsplit(readChar("trees.txt", 282), "\\*")
  trees = c()
  at_back = TRUE
  for (row in rows[[1]]) {
    if (at_back) {
      trees = append(trees, strsplit(row, "&"))
    }
    else {
      trees = c(strsplit(row, "&"), trees)
    }
    at_back = !at_back
  }
  
  trees
}

calculate_average_age <- function(trees) {
  total_age = 0
  count = 0
  for (tree_info in trees) {
    name = tree_info[1]
    age = as.numeric(tree_info[2])
    leaf_type = tree_info[3]
    
    total_age = total_age + age
    count = count + 1
  }
  
  total_age / count
}

calculate_leaf_type_count <- function(trees) {
  coniferous_count = 0
  broadleaf_count = 0
  for (tree_info in trees) {
    name = tree_info[1]
    age = tree_info[2]
    leaf_type = tree_info[3]
   
    #increment broadleaf_count if leaf_type if broadleaf
    if (leaf_type == "broadleaf") {
      broadleaf_count = broadleaf_count + 1
    }

    #otherwise, increment coniferous_count
    if (leaf_type == "coniferous") {
      coniferous_count = coniferous_count + 1
    }
  }
  c(coniferous = coniferous_count, broadleaf = broadleaf_count)
}

trees_in_alphabetical_order <- function(trees) {
  ordered_trees = list()
  
  for (tree_info in trees) {
    name = tree_info[1]
    age = tree_info[2]
    leaf_type = tree_info[3]
    if (length(ordered_trees) == 0) {
      ordered_trees = c(tolower(name))
    }
    else {
      #convert name to lowercase
      tolower(name)
      
      #find the correct index to insert the tree name into
      index = 1
      while (index <= length(ordered_trees) && name > ordered_trees[index]) {
        index = index + 1
      }
      
      #insert the tree name into the ordered_trees list
      #NOTE in Rstudio you may have trouble viewing the ordered_trees
      #data structure using the panel on the right. If you want
      #to see all of ordered_trees while debugging you can type 
      #'ordered_trees' into the console on the bottom.
      ordered_trees = append(ordered_trees, name, index - 1)
    }
  }
  ordered_trees
}

trees = parse_trees()

#
# activity 1
#

#what is the value in the 'total_age' variable after frisky fir's age has been added?
average_age = calculate_average_age(trees)


leaf_type_count = calculate_leaf_type_count(trees)
print(leaf_type_count)

#
# activity 2
#

#there are 10 trees, but the total of 'coniferous' and 'broadleaf' is only 9, why is this?
leaf_type_count = calculate_leaf_type_count(trees)


tree_names = trees_in_alphabetical_order(trees)
print(tree_names)

#
# activity 3
#

#tree_names are not correctly placed in alphabetical order, why is this?
tree_names = trees_in_alphabetical_order(trees)
