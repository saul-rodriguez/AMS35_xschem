import numpy as np
import matplotlib.pyplot as plt

from pathlib import Path
import os

# Get the directory of the current script
script_path = Path(__file__).resolve()
script_dir = script_path.parent

print(f"Script directory: {script_dir}")

file_path_poles = str(script_dir) + '/pole.txt'
file_path_zeros = str(script_dir) + '/zero.txt'


# Read poles from file
try:
    with open(file_path_poles, 'r', encoding='utf-8') as file:
        content = file.readlines()
        print(content)
        count = len(content)
except FileNotFoundError:
    print(f"Error: The file '{file_path_poles}' was not found.")
    count = 0
except Exception as e:
    print(f"An error occurred: {e}")

print(f'The count is: {count}')

pole_real = []
pole_imag = []

for i in range(count):
    line = content[i].split()
    lenght = len(line)
    num_pz = lenght/3

    index = 0
    for j in range(int(num_pz)):
        index += 1
        pole_real.append(float(line[index]))
        index += 1
        pole_imag.append(float(line[index]))
        index += 1

print(pole_real)
print(pole_imag)

npole_real = np.array(pole_real)
npole_imag = np.array(pole_imag)

# Read zeros from file
try:
    with open(file_path_zeros, 'r', encoding='utf-8') as file:
        content = file.readlines()
        print(content)
        count = len(content)
except FileNotFoundError:
    print(f"Error: The file '{file_path_zeros}' was not found.")
    count = 0
except Exception as e:
    print(f"An error occurred: {e}")


print(f'The count is: {count}')

zero_real = []
zero_imag = []

for i in range(count):
    line = content[i].split()
    lenght = len(line)
    num_pz = lenght/3

    index = 0
    for j in range(int(num_pz)):
        index += 1
        zero_real.append(float(line[index]))
        index += 1
        zero_imag.append(float(line[index]))
        index += 1

print(zero_real)
print(zero_imag)

nzero_real = np.array(zero_real)
nzero_imag = np.array(zero_imag)

# Plot pole and zeros

plt.scatter(npole_real, npole_imag, marker='x', color='red', label='Poles')
plt.scatter(nzero_real, nzero_imag, marker='o', facecolors='none', edgecolors='blue', label='Zeros')
plt.title('Pole-Zero Plot')
plt.xlabel('Real Part')
plt.ylabel('Imaginary Part')
plt.grid()
plt.axhline(0, color='black',linewidth=0.5, ls='--')
plt.axvline(0, color='black',linewidth=0.5, ls='--')
plt.show()


