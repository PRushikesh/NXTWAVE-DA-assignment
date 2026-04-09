def get_unique_string(input_string):
    unique_str = ""
    
    # Use a loop to check each character
    for char in input_string:
        # Only add the character if it is not already in our unique_str
        if char not in unique_str:
            unique_str += char
            
    return unique_str

# Example Usage:
text = "banana"
result = get_unique_string(text)

print(f"Original String: {text}")
print(f"Unique String: {result}") # Output: ban