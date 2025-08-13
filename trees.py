def parse_trees():
    trees = []
    rows = open('trees.txt').read().split('*')
    at_back = True
    for row in rows:
        if at_back:
            trees.append(row.split('&'))
        else:
            trees.insert(0, row.split('&'))
        at_back = not at_back
    return trees

def calculate_average_age(trees):
    total_age = 0
    count = 0
    
    for [name, age, leaf_type] in trees:
        count += 1
        total_age += int(age)

    return total_age / count

def calculate_leaf_type_count(trees):
    coniferous_count = 0
    broadleaf_count = 0

    for [name, age, leaf_type] in trees:
        #increment broadleaf_count if leaf_type is broadleaf
        if leaf_type == "broadleaf":
            broadleaf_count += 1
        
        #otherwise, increment coniferous_count
        if leaf_type == "coniferous":
            coniferous_count += 1

    return {
        "coniferous": coniferous_count,
        "broadleaf": broadleaf_count
    }

def trees_in_alphabetical_order(trees):
    ordered_trees = []

    for [name, age, leaf_type] in trees:
        if len(ordered_trees) == 0:
            #if it is the first tree, put it into the ordered_trees array
            ordered_trees.append(name.lower())
        else:
            #convert name to lowercase
            name.lower()

            #find the correct index to insert the tree name to
            index = 0
            while index < len(ordered_trees) and name > ordered_trees[index]:
                index += 1

            #insert the tree
            ordered_trees.insert(index, name.lower())

    return ordered_trees

trees = parse_trees()
print(trees_in_alphabetical_order(trees))
