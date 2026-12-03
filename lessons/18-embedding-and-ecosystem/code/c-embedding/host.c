/* host.c - a tiny C program that embeds Lua 5.4 and exposes a C function.
 *
 * Build (Linux/macOS, Lua 5.4 dev package installed):
 *   make
 * Run:
 *   ./host
 */
#include <stdio.h>
#include <lua.h>
#include <lauxlib.h>
#include <lualib.h>

/* A C function callable from Lua:  add(a, b) -> a + b */
static int l_add(lua_State *L) {
    lua_Number a = luaL_checknumber(L, 1);   /* argument 1 (raises a Lua error if not a number) */
    lua_Number b = luaL_checknumber(L, 2);
    lua_pushnumber(L, a + b);                /* push the result */
    return 1;                                /* number of results */
}

int main(void) {
    lua_State *L = luaL_newstate();          /* create a new Lua state */
    luaL_openlibs(L);                        /* open the standard libraries */

    lua_pushcfunction(L, l_add);             /* expose the C function as a global */
    lua_setglobal(L, "add");

    /* run a Lua snippet that uses it */
    const char *script =
        "print('2 + 3 =', add(2, 3))\n"
        "config = { title = 'Hosted by C', width = 640 }\n";
    if (luaL_dostring(L, script) != LUA_OK) {
        fprintf(stderr, "Lua error: %s\n", lua_tostring(L, -1));
        lua_close(L);
        return 1;
    }

    /* read a Lua global table from C */
    lua_getglobal(L, "config");
    lua_getfield(L, -1, "title");
    printf("title from Lua: %s\n", lua_tostring(L, -1));
    lua_pop(L, 2);                           /* clean the stack */

    lua_close(L);
    return 0;
}
