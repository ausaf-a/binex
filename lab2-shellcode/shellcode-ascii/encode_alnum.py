#!/usr/bin/env python3

from z3 import *
import itertools

class Z3ShellcodeEncoder:
    def __init__(self):
        self.ascii_min = 0x20
        self.ascii_max = 0x7E
        
    def solve_xor_only(self, target_byte, max_ops=5):
        """Try to encode target_byte using only XOR operations"""
        for num_ops in range(1, max_ops + 1):
            s = Solver()
            
            # Create variables for each XOR operation
            xor_vars = [BitVec(f'x{i}', 8) for i in range(num_ops)]
            
            # Constraint: XOR chain equals target
            expr = BitVecVal(0, 8)  # Start with 0
            for var in xor_vars:
                expr = expr ^ var
            s.add(expr == BitVecVal(target_byte, 8))
            
            # ASCII constraints
            for var in xor_vars:
                s.add(var >= self.ascii_min)
                s.add(var <= self.ascii_max)
            
            if s.check() == sat:
                model = s.model()
                result = [model.evaluate(var).as_long() for var in xor_vars]
                return ('XOR', result)
        
        return None
    
    def solve_sub_only(self, target_byte, start_val=0, max_ops=5):
        """Try to encode target_byte using only SUB operations"""
        for num_ops in range(1, max_ops + 1):
            s = Solver()
            
            # Create variables for each SUB operation
            sub_vars = [BitVec(f's{i}', 8) for i in range(num_ops)]
            
            # Constraint: start_val - sum(subs) = target (mod 256)
            expr = BitVecVal(start_val, 8)
            for var in sub_vars:
                expr = expr - var
            s.add(expr == BitVecVal(target_byte, 8))
            
            # ASCII constraints
            for var in sub_vars:
                s.add(var >= self.ascii_min)
                s.add(var <= self.ascii_max)
            
            if s.check() == sat:
                model = s.model()
                result = [model.evaluate(var).as_long() for var in sub_vars]
                return ('SUB', result)
        
        return None
    
    def solve_mixed_xor_sub(self, target_byte, max_total_ops=6):
        """Try to encode using combination of XOR and SUB operations"""
        # Try different combinations: 1 XOR + N SUBs, 2 XORs + N SUBs, etc.
        for total_ops in range(2, max_total_ops + 1):
            for num_xors in range(1, total_ops):
                num_subs = total_ops - num_xors
                
                s = Solver()
                
                # Create variables
                xor_vars = [BitVec(f'x{i}', 8) for i in range(num_xors)]
                sub_vars = [BitVec(f's{i}', 8) for i in range(num_subs)]
                
                # Build expression: 0 XOR x1 XOR x2... SUB s1 SUB s2...
                expr = BitVecVal(0, 8)
                
                # Apply XORs
                for var in xor_vars:
                    expr = expr ^ var
                
                # Apply SUBs
                for var in sub_vars:
                    expr = expr - var
                
                s.add(expr == BitVecVal(target_byte, 8))
                
                # ASCII constraints
                for var in xor_vars + sub_vars:
                    s.add(var >= self.ascii_min)
                    s.add(var <= self.ascii_max)
                
                if s.check() == sat:
                    model = s.model()
                    xor_vals = [model.evaluate(var).as_long() for var in xor_vars]
                    sub_vals = [model.evaluate(var).as_long() for var in sub_vars]
                    return ('MIXED', xor_vals, sub_vals)
        
        return None
    
    def encode_byte(self, target_byte):
        """Find the best encoding for a target byte"""
        
        # Try XOR only first (simplest)
        result = self.solve_xor_only(target_byte)
        if result:
            return result
        
        # Try SUB only
        result = self.solve_sub_only(target_byte)
        if result:
            return result
        
        # Try mixed XOR+SUB
        result = self.solve_mixed_xor_sub(target_byte)
        if result:
            return result
        
        return None
    
    def encode_shellcode(self, shellcode_bytes):
        """Encode entire shellcode"""
        encodings = []
        
        for i, byte_val in enumerate(shellcode_bytes):
            print(f"Encoding byte {i}: 0x{byte_val:02x}")
            
            encoding = self.encode_byte(byte_val)
            if encoding is None:
                print(f"  FAILED to encode 0x{byte_val:02x}")
                return None
            
            encodings.append(encoding)
            
            # Print encoding
            if encoding[0] == 'XOR':
                xor_vals = encoding[1]
                print(f"  XOR: {' ^ '.join(f'0x{x:02x}' for x in xor_vals)}")
            elif encoding[0] == 'SUB':
                sub_vals = encoding[1]
                print(f"  SUB: 0 - {' - '.join(f'0x{s:02x}' for s in sub_vals)}")
            elif encoding[0] == 'MIXED':
                xor_vals, sub_vals = encoding[1], encoding[2]
                print(f"  MIXED: 0 ^ {' ^ '.join(f'0x{x:02x}' for x in xor_vals)} - {' - '.join(f'0x{s:02x}' for s in sub_vals)}")
        
        return encodings
    
    def generate_decoder_asm(self, encodings):
        """Generate assembly code for decoder"""
        decoder = "decoder_loop:\\n"
        
        for i, encoding in enumerate(encodings):
            decoder += f"    ; Decode byte {i}\\n"
            decoder += "    xor al, al\\n"  # Start with 0
            
            if encoding[0] == 'XOR':
                for xor_val in encoding[1]:
                    decoder += f"    xor al, 0x{xor_val:02x}\\n"
            
            elif encoding[0] == 'SUB':
                for sub_val in encoding[1]:
                    decoder += f"    sub al, 0x{sub_val:02x}\\n"
            
            elif encoding[0] == 'MIXED':
                xor_vals, sub_vals = encoding[1], encoding[2]
                for xor_val in xor_vals:
                    decoder += f"    xor al, 0x{xor_val:02x}\\n"
                for sub_val in sub_vals:
                    decoder += f"    sub al, 0x{sub_val:02x}\\n"
            
            decoder += f"    mov [rdx + {i}], al\\n"  # Store decoded byte
        
        decoder += "    ; Jump to decoded shellcode\\n"
        decoder += "    jmp rdx\\n"
        
        return decoder

def test_with_sample_alphabet():
    """Test encoder with the provided alphabet"""
    alphabet = [0x0, 0x1, 0x2, 0x4, 0x5, 0xb, 0xf, 0x1a, 0x2f, 0x31, 0x3c, 0x48, 
                0x5f, 0x61, 0x63, 0x66, 0x67, 0x6c, 0x6f, 0x70, 0x72, 0x81, 0x89, 
                0xc0, 0xc2, 0xc7, 0xd2, 0xe6, 0xe8, 0xec, 0xf6, 0xff]
    
    encoder = Z3ShellcodeEncoder()
    
    print("Testing Z3 encoder on provided alphabet...")
    print("=" * 50)
    
    encodings = encoder.encode_shellcode(alphabet)
    
    if encodings:
        print("\\n" + "=" * 50)
        print("SUCCESS! All bytes encoded.")
        print("\\nDecoder assembly:")
        print("=" * 50)
        decoder_asm = encoder.generate_decoder_asm(encodings)
        print(decoder_asm)
        
        # Statistics
        xor_only = sum(1 for e in encodings if e[0] == 'XOR')
        sub_only = sum(1 for e in encodings if e[0] == 'SUB')
        mixed = sum(1 for e in encodings if e[0] == 'MIXED')
        
        print(f"\\nStatistics:")
        print(f"XOR only: {xor_only}")
        print(f"SUB only: {sub_only}")
        print(f"Mixed: {mixed}")
        
    else:
        print("FAILED: Could not encode all bytes")
    
    return encodings

if __name__ == "__main__":
    test_with_sample_alphabet()