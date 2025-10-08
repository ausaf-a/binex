import subprocess
import tempfile
import os
import csv
import sys
import re


def asm(byte_array): 
	with tempfile.NamedTemporaryFile(delete=False) as tmp_file:
		tmp_file.write(bytes(byte_array))
		tmp_filename = tmp_file.name

	try:

		result = subprocess.run([
				'objdump', '-M', 'intel', '-D', '-b', 'binary', '-m', 'i386:x86-64', tmp_filename
			], capture_output=True, text=True, timeout=5)

		# print(f"command:{' '.join([
		#         'objdump', '-M', 'intel', '-D', '-b', 'binary', '-m', 'i386:x86-64', tmp_filename
		#     ])}")
		if result.returncode == 0: # succeeded
			lines = result.stdout.split('\n')
			# Find the first instruction line using regex
			instr_re = re.compile(r'^\s*\d+:')
			curr = 0
			while curr < len(lines):
				line = lines[curr]
				if instr_re.match(line):
					break
				curr += 1
			instructions = []
			while curr < len(lines):
				line = lines[curr]
				if not instr_re.match(line):
					break
				# print(line)
				ins = ' '.join(line.split('\t')[2:]) # skip the first two tokens
				instructions.append(ins)
				curr += 1
			return ';'.join(instructions)
		else: 
			return "(objdump failed)"

	except subprocess.TimeoutExpired:
		return "(objdump timeout)"
	except Exception as e:
		return "(exception) " + str(e)


# Allowed bytes
allowed = [b for b in range(0x20,0x7f)]
print(f"We are allowed to use:'{''.join([chr(c) for c in allowed])}'")

# REX prefixes 
rexp = [b for b in range(0x41,0x50)]
print(f"We have these REX prefixes:'{''.join([chr(c) for c in rexp])}'")


rex = []
for prefix in rexp:
	for byte in allowed: 
		rex.append([prefix, byte])


# Write REX+ASCII combinations
# with open('rex_output.csv', 'w', newline='') as csvfile:
# 	writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
# 	writer.writerow(['txt', 'ins'])
# 	for ri in rex:
# 		txt = ''.join([chr(b) for b in ri])
# 		ins = asm(ri)
# 		txt_escaped = txt.replace('"', '""').replace("'", "''")
# 		ins_escaped = ins.replace('"', '""').replace("'", "''")
# 		writer.writerow([txt_escaped, ins_escaped])

# Write all possible two-byte ASCII instructions, using a set to prevent duplicates
ascii_pairs = set()
for b1 in allowed:
	for b2 in allowed:
		ascii_pairs.add((b1, b2))

# write every possible one
# with open('ascii2_output.csv', 'w', newline='') as csvfile:
# 	writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
# 	writer.writerow(['txt', 'ins'])
# 	for pair in ascii_pairs:
# 		txt = ''.join([chr(b) for b in pair])
# 		ins = asm(list(pair))
# 		txt_escaped = txt.replace('"', '""').replace("'", "''")
# 		ins_escaped = ins.replace('"', '""').replace("'", "''")
# 		writer.writerow([txt_escaped, ins_escaped])

# write only the ones which are single instructions
with open('ascii2_instructions.csv', 'w', newline='') as csvfile:
	writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
	writer.writerow(['txt', 'ins'])
	for pair in ascii_pairs:
		txt = ''.join([chr(b) for b in pair])
		ins = asm(list(pair))
		if ';' in ins: 
			continue # skip since this doesn't make a new instruyction
		txt_escaped = txt.replace('"', '""').replace("'", "''")
		ins_escaped = ins.replace('"', '""').replace("'", "''")
		writer.writerow([txt_escaped, ins_escaped])
