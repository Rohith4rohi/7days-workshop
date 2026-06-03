# 1. Linear Search
from xml.dom.minidom import Element

arr = [10,20,30,40]
key = 30

if key in arr:
    print("Found")
else:
    print("Not Found")


# 2. Sort List
arr = [5,1,8,3]
arr.sort()
print(arr)


# 3. Find Duplicate Elements
arr = [1,2,3,2,4,1]

dup = []

for i in arr:
    if arr.count(i) > 1 and i not in dup:
        dup.append(i)

print(dup)


# 4. Missing Number
arr = [1,2,3,5]

n = 5

missing = n*(n+1)//2 - sum(arr)

print(missing)


# 5. Anagram Check
s1 = "listen"
s2 = "silent"

if sorted(s1) == sorted(s2):
    print("Anagram")
else:
    print("Not Anagram")


# 6. Common Elements
a = [1,2,3,4]
b = [3,4,5,6]

common = []

for i in a:
    if i in b:
        common.append(i)

print(common)


# 7. Pair Sum
arr = [2,7,11,15]
target = 9

for i in range(len(arr)):
    for j in range(i+1,len(arr)):
        if arr[i]+arr[j] == target:
            print(arr[i], arr[j])
# 8. Reverse String
s = "Rohith"

print(s[::-1])


# 9. Count Vowels
s = "education"

count = 0

for ch in s:
    if ch.lower() in "aeiou":
        count += 1

print(count)


# 10. Palindrome
s = "madam"

if s == s[::-1]:
    print("Palindrome")
# 11. Largest Element
arr = [10,50,20,90,30]

print(max(arr))


# 12. Second Largest Element
arr = [10,50,20,90,30]

arr.sort()

print(arr[-2])