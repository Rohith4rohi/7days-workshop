# try-except
try:
    a = 10
    b = 0
    print(a/b)

except ZeroDivisionError:
    print("Cannot divide by zero")
# try-except-finally
try:
    print(10/0)

except:
    print("Error")

finally:
    print("Program Ended")

# 4. Python File Handling

# Create and Write
file = open("data.txt","w")
file.write("Hello Rohith")
file.close()

# Read File
file = open("data.txt","r")
print(file.read())
file.close()

# Append Data
file = open("data.txt","a")
file.write("\nNew Data")
file.close()

# 8 Python File/Exception Programs

# 1. Write Data into File
f=open("sample.txt","w")
f.write("Hello")
f.close()

# 2. Read File
f=open("sample.txt","r")
print(f.read())

# 3. Count Words
f=open("sample.txt","r")
data=f.read()

words=len(data.split())
print(words)

# 4. Copy File
with open("a.txt","r") as f1:
    data=f1.read()

with open("b.txt","w") as f2:
    f2.write(data)

# 5. Handle Divide by Zero
try:
    print(10/0)
except:
    print("Cannot divide")

# 6. Handle File Not Found
try:
    open("abc.txt")
except FileNotFoundError:
    print("File not found")

# 7. User Input Exception
try:
    num=int(input())
except ValueError:
    print("Enter number only")

# 8. Multiple Exceptions
try:
    a=int(input())
    print(10/a)

except ZeroDivisionError:
    print("Cannot divide by zero")

except ValueError:
    print("Invalid Input")