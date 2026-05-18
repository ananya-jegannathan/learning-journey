import sys
import re

def increment_match(match):
    return f"## {int(match.group(1)) + 1}.{match.group(2)}"

def main():
    if len(sys.argv) != 3:
        print("Incorrect number of arguments. Usage: python script.py <input_file> <header number to increment>")
        sys.exit(1)

    input_file = sys.argv[1]
    with open(input_file, 'r') as f:
        content = f.read()
    
    header_number = int(sys.argv[2])
    split_pattern = r"^## " + (str(header_number)) + r"\."
    matches = list(re.finditer(split_pattern, content, flags=re.MULTILINE))

    if not matches:
        print(f"No headers found with number {header_number}.")
        sys.exit(1)
    
    elif len(matches) == 1:
        print(f"Only one header found with number {header_number}. Will only increment in case of multiple headers with the same number.")
        sys.exit(1)

    else:
        first_end = matches[0].end()
        unchanged_content = content[:first_end]
        changed_content = content[first_end:]

        header_pattern = r"^## (\d+)\.(.*)$"

        before = list(re.finditer(header_pattern, changed_content, flags=re.MULTILINE))
        for i in range(len(before)-1):
            if int(before[i].group(1)) > int(before[i+1].group(1)):
                print(f"Headers are not in order. Found {before[i].group(1)} followed by {before[i+1].group(1)}.")
                proceed = input("Proceed anyway? (y/n): ")
                if proceed.lower() != 'y':
                    print("Aborting.")
                    sys.exit(1)

        changed_content = re.sub(header_pattern, increment_match, changed_content, flags=re.MULTILINE)
        
        after = list(re.finditer(header_pattern, changed_content, flags=re.MULTILINE))

        new_content = unchanged_content + changed_content

        print("Previewing changed content:\n")
        for i in range(len(before)):
            print(before[i].group() + " -> " + after[i].group())

        confirm = input("Proceed? (y/n): ")
        if confirm.lower() != 'y':
            print("Aborting.")
            sys.exit(0)

        with open(input_file, 'w') as f:
            f.write(new_content)

if __name__ == "__main__":
    main()