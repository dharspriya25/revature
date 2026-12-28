arr = [112,77,89,66,555,444]

largest = arr[0]
second = arr[0]

for num in arr:
    if num > largest:
        second = largest
        largest = num
    elif num > second and num != largest:
        second = num

print(second)
