from trees import(
    parse_trees, 
    calculate_average_age,
    calculate_leaf_type_count,
    trees_in_alphabetical_order
)

trees = parse_trees()

"""
activity 1
"""
#what is the value in the 'total_age' variable after frisky fir's age has been added?
average_age = calculate_average_age(trees)


"""
activity 2
"""
leaf_type_count = calculate_leaf_type_count(trees)
print(leaf_type_count)

#there are 10 trees, but the total of 'coniferous' and 'broadleaf' is only 9, why is this?
leaf_type_count = calculate_leaf_type_count(trees)


"""
activity 3
"""
tree_names = trees_in_alphabetical_order(trees)
print(tree_names)

#tree_names are not correctly placed in alphabetical order, why is this?
tree_names = trees_in_alphabetical_order(trees)
