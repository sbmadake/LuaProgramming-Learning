-- string.pack / unpack: binary serialisation
local bytes = string.pack("<I2", 513)                    -- little-endian unsigned 16-bit
print(#bytes, bytes:byte(1, -1))
print(string.unpack("<I2", bytes))                       -- value and the next position

local packet = string.pack(">I1 I2 s1 d", 7, 1000, "hello", 3.5)   -- big-endian: id, len, short string, double
print(#packet, string.packsize(">I1 I2"))
local id, n, text, num, nextpos = string.unpack(">I1 I2 s1 d", packet)
print(id, n, text, num, nextpos == #packet + 1)

-- hex dump
local function hex(s) return (s:gsub(".", function(c) return string.format("%02x ", c:byte()) end)) end
print(hex(string.pack(">I4", 0xCAFEBABE)))
print(hex(string.pack("<i4", -2)))
print(pcall(string.pack, "I1", 300))                     -- overflow check
