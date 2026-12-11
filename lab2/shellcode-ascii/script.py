#!/usr/bin/env python3

import subprocess
import tempfile
import os

def analyze_ascii_instructions():
    """
    Analyze each ASCII printable character (0x20-0x7E) to see what 
    x86-64 instruction it corresponds to when disassembled.
    """
    
    print("ASCII x86-64 Instruction Analysis")
    print("=" * 50)
    print(f"{'Char':<4} {'Hex':<6} {'Instruction':<30}")
    print("-" * 50)
    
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
                'objdump', '-D', '-b', 'binary', '-m', 'i386:x86-64', tmp_filename
            ], capture_output=True, text=True, timeout=5)
            
            if result.returncode == 0:
                lines = result.stdout.split('\n')
                # Find the line with the actual instruction
                instruction = "???"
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
                            instruction = instruction_part.split(' ', 1)[-1] if ' ' in instruction_part else instruction_part
                        break
                
                # Clean up instruction text
                if instruction == "???":
                    instruction = "(invalid)"
                elif "(bad)" in instruction:
                    instruction = "(bad/invalid)"
                
                print(f"'{char}'  {hex_val:<6} {instruction:<30}")
            else:
                print(f"'{char}'  {hex_val:<6} {'(disasm error)':<30}")
                
        except subprocess.TimeoutExpired:
            print(f"'{char}'  {hex_val:<6} {'(timeout)':<30}")
        except Exception as e:
            print(f"'{char}'  {hex_val:<6} {'(error)':<30}")
        finally:
            # Clean up temp file
            try:
                os.unlink(tmp_filename)
            except:
                pass

    print("\n" + "=" * 50)
    print("Key observations:")
    print("- Look for single-byte instructions (not multi-byte sequences)")
    print("- REX prefixes (0x40-0x4f) are important for 64-bit operations")
    print("- Push/Pop instructions (0x50-0x5f) are very useful for stack manipulation")
    print("- Some arithmetic operations available with immediate values")

if __name__ == "__main__":
    analyze_ascii_instructions()
