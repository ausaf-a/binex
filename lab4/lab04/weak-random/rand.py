import ctypes

# Load libc
libc = ctypes.CDLL("libc.so.6")  # or whatever libc version

# Set seed and get rand value
def get_libc_rand(seed):
    libc.srand(seed)
    return libc.rand()
