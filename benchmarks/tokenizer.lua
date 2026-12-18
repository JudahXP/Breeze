local file = assert(io.open(arg[1], "rb"))
local s = file:read("*a")
file:close()
local tokens, i = {}, 1
while i <= #s do
    local first, kind = i, nil
    local ch = s:sub(i,i)
    if ch:match("[A-Za-z_]") then
        i = s:find("[^A-Za-z0-9_]", i) or #s + 1
        kind = "word"
    elseif ch:match("%d") then
        i = s:find("%D", i) or #s + 1
        kind = "integer"
    elseif ch == "#" then
        i = s:find("\n", i) or #s + 1
    elseif ch == '"' then
        i = i + 1
        while i <= #s do
            local c = s:sub(i,i)
            i = i + 1
            if c == '"' then kind = "string"; break end
            if c == "\\" then i = i + 1 end
        end
    else
        if not ch:match("%s") then kind = "symbol" end
        i = i + 1
    end
    if kind then tokens[#tokens+1] = kind .. " " .. s:sub(first,i-1) end
end
if arg[2] == "--count" then print(#tokens) else print(table.concat(tokens,"\n")) end
