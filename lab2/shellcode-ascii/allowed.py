#!/usr/bin/env python3

import subprocess
import tempfile
import os
import csv
import sys

def analyze_ascii_instructions():
    """
    Analyze each ASCII printable character (0x20-0x7E) to see what 
    x86-64 instruction it corresponds to when disassembled.
    Output in CSV format.
    """
    
    # Create CSV writer
    csvwriter = csv.writer(sys.stdout)
    
    # Write header
    csvwriter.writerow(['Character', 'Hex', 'Instruction'])
    
    for byte_val in range(0x20, 0x7F):  # 0x20 to 0x7E (printable ASCII)
        char = chr(byte_val)
        hex_val = f"0x{byte_val:02x}"
        
        # Create temporary file with single byte
        with tempfile.NamedTemporaryFile(delete=False) as tmp_file:
            tmp_file.write(bytes([byte_val]))
            tmp_filename = tmp_file.name
        
        try:
            # Disassemble the single byte
            result = subprocess.run([
                'objdump', '-M', 'intel', '-D', '-b', 'binary', '-m', 'i386:x86-64', tmp_filename
            ], capture_output=True, text=True, timeout=5)
            
            if result.returncode == 0:
                lines = result.stdout.split('\n')
                # Find the line with the actual instruction
                instruction = "invalid"
                for line in lines:
                    if line.strip().startswith('0:'):
                        # Extract instruction part (after the hex bytes)
                        parts = line.split('\t')
                        if len(parts) >= 3:
                            instruction = parts[2].strip()
                        elif len(parts) >= 2:
                            # Sometimes there's no tab separation
                            instruction_part = parts[1].strip()
                            # Remove hex bytes from beginning
                            if ' ' in instruction_part:
                                instruction = instruction_part.split(' ', 1)[-1]
                            else:
                                instruction = instruction_part
                        break
                
                # Clean up instruction text
                if "(bad)" in instruction:
                    instruction = "bad"
                elif instruction == "invalid" or instruction == "":
                    instruction = "invalid"
                
                csvwriter.writerow([char, hex_val, instruction])
            else:
                csvwriter.writerow([char, hex_val, 'disasm_error'])
                
        except subprocess.TimeoutExpired:
            csvwriter.writerow([char, hex_val, 'timeout'])
        except Exception as e:
            csvwriter.writerow([char, hex_val, 'error'])
        finally:
            # Clean up temp file
            try:
                os.unlink(tmp_filename)
            except:
                pass

if __name__ == "__main__":
    analyze_ascii_instructions()
