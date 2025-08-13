def do_something_to_arrays(arr1, arr2):
    while (len(arr1) > 0):
        for val in arr1:
            arr2.append(val)
        arr1.pop()

    return arr2

arr1 = [3, 2, 1]
arr2 = [5]
out_arr = do_something_to_arrays(arr1, arr2)
print(out_arr)