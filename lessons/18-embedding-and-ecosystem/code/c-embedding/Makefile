# Adjust LUA_PKG to match your system (lua5.4, lua-5.4, lua)
LUA_PKG ?= lua5.4
CFLAGS  += $(shell pkg-config --cflags $(LUA_PKG))
LDLIBS  += $(shell pkg-config --libs $(LUA_PKG))

host: host.c
	$(CC) $(CFLAGS) -o host host.c $(LDLIBS)

clean:
	rm -f host
