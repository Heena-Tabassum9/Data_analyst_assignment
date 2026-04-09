""" 2)
You are given a string, remove all the duplicates and print the unique string.
Use loop in the python. """


# Function to remove duplicate characters
def remove_duplicates(input_string):
    result = ""

    for char in input_string:
        if char not in result:
            result += char

    return result


# Test cases
print(remove_duplicates("programming"))  # Expected: progamin
print(remove_duplicates("hello"))        # Expected: helo