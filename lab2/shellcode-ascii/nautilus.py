#!/usr/bin/env python3
import argparse
import subprocess
import tempfile
import csv
import sys
import re

NAUTILUS_ART = r"""
 _   _             _ _ _           
| \ | |           | | (_)          
|  \| | ___   ___ | | |_  ___ ___  
| . ` |/ _ \ / _ \| | | |/ __/ _ \ 
| |\  | (_) | (_) | | | | (_|  __/ 
|_| \_|\___/ \___/|_|_|_|\___\___| 
"""

def asm(byte_array, arch='x86-64'):
    with tempfile.NamedTemporaryFile(delete=False) as tmp_file:
        tmp_file.write(bytes(byte_array))
        tmp_filename = tmp_file.name
    try:
        result = subprocess.run([
            'objdump', '-M', 'intel', '-D', '-b', 'binary', '-m', f'i386:{arch}', tmp_filename
        ], capture_output=True, text=True, timeout=5)
        if result.returncode == 0:
            lines = result.stdout.split('\n')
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
                ins = ' '.join(line.split('\t')[2:])
                instructions.append(ins)
                curr += 1
            return instructions
        else:
            return "(objdump failed)"
    except subprocess.TimeoutExpired:
        return "(objdump timeout)"
    except Exception as e:
        return f"(exception) {e}"

def escape_csv(val):
    return val.replace('"', '""').replace("'", "''")

def main():
    parser = argparse.ArgumentParser(
        description='Nautilus: ASCII shellcode explorer',
        epilog='Dive deep into shellcode seas!')
    parser.add_argument('--rex', action='store_true', help='Output REX+ASCII combinations to CSV')
    parser.add_argument('--ascii', action='store_true', help='Output all two-byte ASCII instructions to CSV')
    parser.add_argument('--arch', choices=['x86-64', 'x86-32'], default='x86-64', help='Architecture (default: x86-64)')
    parser.add_argument('--output', type=str, help='Output CSV file name')
    parser.add_argument('--art', action='store_true', help='Show Nautilus ASCII art')
    parser.add_argument('--dump-ascii-instructions', action='store_true', help='Output all 1- and 2-char ASCII sequences (single instruction only) to CSV')
    args = parser.parse_args()

    if args.art:
        print(NAUTILUS_ART)
    
    allowed = [b for b in range(0x20, 0x7f)]
    rexp = [b for b in range(0x41, 0x50)]
    
    if args.dump_ascii_instructions:
        out_file = args.output or 'nautilus_ascii_instructions.csv'
        print("[+] Dumping all 1- and 2-character ASCII sequences (single instruction only)...")
        allowed = [b for b in range(0x20, 0x7f)]
        seen = set()
        with open(out_file, 'w', newline='') as csvfile:
            writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
            writer.writerow(['txt', 'ins'])
            # 1-char sequences
            for b in allowed:
                txt = chr(b)
                ins_list = asm([b])
                if ins_list and len(ins_list) == 1:
                    key = (txt, ins_list[0])
                    if key not in seen:
                        writer.writerow([escape_csv(txt), escape_csv(ins_list[0])])
                        seen.add(key)
            # 2-char sequences
            for b1 in allowed:
                for b2 in allowed:
                    txt = chr(b1) + chr(b2)
                    ins_list = asm([b1, b2])
                    if ins_list and len(ins_list) == 1:
                        key = (txt, ins_list[0])
                        if key not in seen:
                            writer.writerow([escape_csv(txt), escape_csv(ins_list[0])])
                            seen.add(key)
        print(f"[+] Output written to {out_file}")

    if args.rex:
        out_file = args.output or 'nautilus_rex.csv'
        print("[+] Generating REX+ASCII combinations...")
        rex = []
        for prefix in rexp:
            for byte in allowed:
                rex.append([prefix, byte])
        with open(out_file, 'w', newline='') as csvfile:
            writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
            writer.writerow(['txt', 'ins'])
            for ri in rex:
                txt = ''.join([chr(b) for b in ri])
                ins = asm(ri, arch=args.arch)
                writer.writerow([escape_csv(txt), escape_csv(ins)])
        print(f"[+] Output written to {out_file}")

    if args.ascii:
        out_file = args.output or 'nautilus_ascii.csv'
        print("[+] Generating all two-byte ASCII instructions...")
        ascii_pairs = set()
        for b1 in allowed:
            for b2 in allowed:
                ascii_pairs.add((b1, b2))
        with open(out_file, 'w', newline='') as csvfile:
            writer = csv.writer(csvfile, quoting=csv.QUOTE_ALL)
            writer.writerow(['txt', 'ins'])
            for pair in ascii_pairs:
                txt = ''.join([chr(b) for b in pair])
                ins = asm(list(pair), arch=args.arch)
                writer.writerow([escape_csv(txt), escape_csv(ins)])
        print(f"[+] Output written to {out_file}")

    if not (args.rex or args.ascii or args.art):
        print(NAUTILUS_ART)
        print("Welcome to Nautilus REPL! Type an ASCII string and press Enter to see the decoded shellcode instruction. Type 'exit' or Ctrl+C to quit.\n")
        while True:
            try:
                user_input = input('nautilus> ')
                if user_input.strip().lower() == 'exit':
                    print('Goodbye!')
                    break
                # Convert input to byte array
                byte_array = [ord(c) for c in user_input]
                ins_list = asm(byte_array)
                if not ins_list:
                    print("No instruction decoded.\n")
                else:
                    print("Instructions:")
                    for ins in ins_list:
                        print(ins)
                    print()
            except KeyboardInterrupt:
                print('\nGoodbye!')
                break
            except Exception as e:
                print(f"Error: {e}\n")

if __name__ == '__main__':
    main()
