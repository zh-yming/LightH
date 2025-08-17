import subprocess
import random

def run_outofbound_test():
    equal_count = 0
    total_runs = 1000

    for _ in range(total_runs):
        # Randomly generate 0 or 1 as input
        input_value = random.randint(0, 1)
        
        # Run the ./outofbound program and pass input_value as input
        result = subprocess.run(['taskset', '0x1', './outofbound', str(input_value)], stdout=subprocess.PIPE, text=True)

        # Capture the program's output and strip extra whitespace
        output_value = result.stdout.strip()
        # Ensure the output is a valid number and perform comparison
        try:
            if int(output_value) == input_value:
                equal_count += 1
        except ValueError:
            print(f"Invalid output: {output_value}")

    # Calculate the percentage
    percentage = (equal_count / total_runs) * 100
    return percentage

if __name__ == "__main__":
    result_percentage = run_outofbound_test()
    print(f"Percentage of equal input and output: {result_percentage:.2f}%")
