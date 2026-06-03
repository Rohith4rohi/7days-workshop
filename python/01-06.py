# 1. Check Even or Odd
num = int(input())
if num % 2 == 0:
    print("Even")
else:
    print("Odd")


# 2. Prime Number
num = int(input())
count = 0
for i in range(1, num+1):
    if num % i == 0:
        count += 1
if count == 2:
    print("Prime")
else:
    print("Not Prime")


# 3. Fibonacci Series
a,b = 0,1

for i in range(10):
    print(a,end=" ")
    a,b = b,a+b


# 4. Reverse a String
s = input()

print(s[::-1])


# 5. Vowel Count
s = input().lower()

count = 0

for ch in s:
    if ch in "aeiou":
        count += 1

print(count)


# 6. Sum of List Elements
nums = [10,20,30,40]

print(sum(nums))


# 7. Maximum Element
nums = [10,50,20,100]

print(max(nums))


# 8. Minimum Element
nums = [10,50,20,100]

print(min(nums))


# 9. Frequency Count
nums = [1,2,2,3,3,3]

freq = {}

for num in nums:
    freq[num] = freq.get(num,0)+1

print(freq)


# 10. Remove Duplicates
nums = [1,2,2,3,3,4]

result = list(set(nums))

print(result)