arr = [0, 4, 0, 2, 7, 0, 9]
result = []
for num in arr:
    if num != 0:
        result.append(num)
for num in arr:
    if num == 0:
        result.append(num)
print(result)