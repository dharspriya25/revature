arr1 = [1, 3, 5, 7]
arr2 = [2, 4, 6, 8]

result = []
i = 0
j = 0

while i < len(arr1) and j < len(arr2):
    if arr1[i] < arr2[j]:
        result.append(arr1[i])
        i += 1
    else:
        result.append(arr2[j])
        j += 1

result += arr1[i:]
result += arr2[j:]

print(result)