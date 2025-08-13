do_something_to_arrays <- function(arr1, arr2) {
  while (length(arr1) > 0) {
    for (val in 1:length(arr1)) {
      arr2 = append(arr2, val)
    }
    arr1 = head(arr1, -1)
  }
  arr2
}

arr1 = c(1, 2, 3)
arr2 = c(5)
out_arr = do_something_to_arrays(arr1, arr2)
print(out_arr)