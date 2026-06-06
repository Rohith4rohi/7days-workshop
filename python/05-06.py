# 1. Palindrome

s=input()

if s==s[::-1]:
    print("Palindrome")
else:
    print("Not Palindrome")


# 2. Second Largest Number
arr=[10,20,30,40]

arr.sort()

print(arr[-2])


# 3. Frequency Count
s="programming"

freq={}

for ch in s:
    freq[ch]=freq.get(ch,0)+1

print(freq)


# 4. Anagram

s1="listen"
s2="silent"

print(sorted(s1)==sorted(s2))


# 5. Missing Number
arr=[1,2,3,5]

n=5

expected=n*(n+1)//2

actual=sum(arr)

print(expected-actual)


# 6. Stack Implementation
stack=[]

stack.append(10)
stack.append(20)

print(stack.pop())


# 7. Queue Implementation
from collections import deque
from tokenize import String

q=deque()

q.append(10)
q.append(20)

print(q.popleft())


# 8. First Non-Repeating Character
s="aabbcdde"

for ch in s:
    if s.count(ch)==1:
        print(ch)
        break


# 9. Pair Sum
arr=[2,7,11,15]
target=9

for i in range(len(arr)):
    for j in range(i+1,len(arr)):
        if arr[i]+arr[j]==target:
            print(arr[i],arr[j])


# 10. Reverse String
s="hello"

print(s[::-1])


# 11. Count Vowels
s="education"

count=0

for ch in s.lower():
    if ch in "aeiou":
        count+=1

print(count)


# 12. Factorial
n=5

fact=1

for i in range(1,n+1):
    fact*=i

print(fact)


# 13. Fibonacci Series
a,b=0,1

for i in range(10):
    print(a,end=" ")
    a,b=b,a+b


# 14. Prime Number
n=13

flag=True

for i in range(2,n):
    if n%i==0:
        flag=False

print(flag)


# 15. Remove Duplicates
arr=[1,2,2,3,4,4]

print(list(set(arr)))