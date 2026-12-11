#!/usr/bin/env python3

import subprocess
import tempfile
import os
import itertools
from capstone import *

def test_ascii_sequence(seq_bytes, max_length=6):
    """Test if a sequence of ASCII bytes forms valid x86-64 instructions"""
    
    # Create capstone disassembler
    md = Cs(CS_ARCH_X86, CS_MODE_64)
    
    results = []
    
    # Try different starting positions and lengths
    for start in range(len(seq_bytes)):
        for length in range(1, min(max_length + 1, len(seq_bytes) - start + 1)):
            test_bytes = seq_bytes[start:start + length]
            
            try:
                # Disassemble the bytes
                instructions = list(md.disasm(bytes(test_bytes), 0))
                
                if instructions:
                    # Check if we consumed all bytes (complete instruction)
                    total_size = sum(insn.size for insn in instructions)
                    if total_size == len(test_bytes):
                        for insn in instructions:
                            results.append({
                                'bytes': test_bytes,
                                'hex': ' '.join(f'{b:02x}' for b in test_bytes),
                                'ascii': ''.join(chr(b) if 32 <= b <= 126 else f'\\x{b:02x}' for b in test_bytes),
                                'instruction': f"{insn.mnemonic} {insn.op_str}",
                                'length': len(test_bytes)
                            })
            except:
                pass
    
    return results

def generate_ascii_sequences(min_len=1, max_len=4):
    """Generate all possible ASCII sequences"""
    ascii_chars = [i for i in range(0x20, 0x7F)]  # printable ASCII
    
    sequences = []
    for length in range(min_len, max_len + 1):
        print(f"Generating sequences of length {length}...")
        for seq in itertools.product(ascii_chars, repeat=length):
            sequences.append(list(seq))
            
            # Don't generate too many at once
            if len(sequences) > 50000:
                yield sequences
                sequences = []
    
    if sequences:
        yield sequences

def main():
    print("Finding all valid ASCII x86-64 instructions...")
    
    all_instructions = []
    sequence_count = 0
    
    # Test sequences up to 4 bytes (to keep it manageable)
    for batch in generate_ascii_sequences(1, 4):
        for seq in batch:
            sequence_count += 1
            if sequence_count % 10000 == 0:
                print(f"Tested {sequence_count} sequences, found {len(all_instructions)} instructions")
            
            results = test_ascii_sequence(seq)
            all_instructions.extend(results)
    
    # Remove duplicates and sort
    unique_instructions = {}
    for inst in all_instructions:
        key = inst['hex']
        if key not in unique_instructions or len(inst['bytes']) < len(unique_instructions[key]['bytes']):
            unique_instructions[key] = inst
    
    # Sort by instruction type and length
    sorted_instructions = sorted(unique_instructions.values(), 
                                key=lambda x: (x['instruction'].split()[0], x['length']))
    
    # Print results
    print(f"\nFound {len(sorted_instructions)} unique ASCII instructions:")
    print("=" * 80)
    
    current_mnemonic = ""
    for inst in sorted_instructions:
        mnemonic = inst['instruction'].split()[0]
        if mnemonic != current_mnemonic:
            print(f"\n--- {mnemonic.upper()} ---")
            current_mnemonic = mnemonic
        
        print(f"{inst['ascii']:>8} | {inst['hex']:>12} | {inst['instruction']}")
    
    # Save to CSV for further analysis
    with open('complete_ascii_instructions.csv', 'w') as f:
        f.write('ascii,hex,instruction,length\n')
        for inst in sorted_instructions:
            f.write(f'"{inst["ascii"]}",{inst["hex"]},"{inst["instruction"]}",{inst["length"]}\n')
    
    print(f"\nResults saved to complete_ascii_instructions.csv")

if __name__ == "__main__":
    main()
