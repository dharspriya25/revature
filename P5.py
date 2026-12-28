arr = [2, 1, 5, 1, 3, 2]
k = 3
maximum = 0
for i in range(len(arr) - k + 1):
    total = sum(arr[i:i+k])
    if total > maximum:
        maximum = total
print(maximum)