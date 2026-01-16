#!/bin/lua
local files = io.popen('find ./'):read('*a')
local headers = {
	"Mirrors of this 'wiki':<br>",
	" [git.gay](https://git.gay/superpowers04/superpowers04/wiki/MC-Info)<br>",
	" [github.com](https://github.com/superpowers04/superpowers04/wiki/MC-Info)<br>",
	"Minecraft Modding Information",
}
local function linkify(name)
	return name:gsub(' ','-'):gsub('(#.-)$',string.lower)
end
local link = ""
filelist = {}
for file in files:gmatch('[^\n]+.md') do
	filelist[#filelist+1] = file
end
table.sort(filelist)
for _,file in pairs(filelist) do
	local contents = io.open(file,'r'):read('*a')
	local name = contents:match('<!%-%- NAME ?: ?(.-) %-%->')
	if name then
		print(name)
		local LINK = link..linkify(file:gsub('^./',''):gsub('%.md$',''))
		headers[#headers+1] = ('* [%s](%s)'):format(name,LINK)
		if(not contents:find('<!%-%- NOINDEX %-%->')) then
			for line in contents:gmatch('[^\n]+') do
				if(line:find('^[\t %*]-##?#? ')) then
					local headerName,headerLink = line:match('<!%-%- hname: (.-) hlink: (.-) %-%->')
					if(headerName) then
						headers[#headers+1] = ('	* [%s](%s#%s)'):format(headerName,LINK,headerLink)
					else
						local _line = line:match('([a-zA-Z0-9][a-zA-Z 0-9]+)'):gsub('^%s+',''):gsub('%s+$','')
						if(_line == "") then
							print(('%q matched nothing!'):format(line))
						else
							headers[#headers+1] = ('	* [%s](%s#%s)'):format(_line,LINK,linkify(_line))
						end
					end
				else

				end
			end
		end
	end
end
for i=0,2 do
	headers[#headers+1] = ""
end
headers[#headers+1] = "<sub>[Mirror of Supers Minecraft Modding Documentation and Lists.md](https://github.com/superpowers04/superpowers04/blob/main/Supers%20Minecraft%20Modding%20Documentation%20and%20Lists.md)</sub>"

local out = table.concat(headers,'\n')
-- print(out)
io.open('_Sidebar.md','w'):write(out)