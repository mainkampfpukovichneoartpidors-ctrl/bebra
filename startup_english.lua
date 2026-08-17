local monitor = peripheral.find("monitor")
monitor.setTextScale(0.5)

local villagers = {
 ["Farmers"]={{name="Ivan",note="Main farmer"},{name="Peter",note="Backup farmer"}},
 ["Fishermen"]={{name="Sergey",note="Main fisherman"},{name="Maxim",note="Backup"}},
 ["Librarians"]={{name="Dmitry",note="Mending"},{name="Roman",note="Efficiency V"}},
 ["Masons"]={{name="Andrey",note="Main mason"},{name="Nikita",note="Backup"}},
 ["Armourers"]={{name="Vlad",note="Diamond armor"}},
 ["Weaponsmiths"]={{name="Arthur",note="Diamond sword"}},
 ["Toolsmiths"]={{name="Mikhail",note="Diamond pickaxe"}},
 ["Butchers"]={{name="Oleg",note="Main butcher"}},
 ["Leatherworkers"]={{name="Ilya",note="Leatherworker"}},
 ["Cartographers"]={{name="Victor",note="Maps"}},
 ["Shepherds"]={{name="Stas",note="Shepherd"}},
 ["Fletchers"]={{name="Egor",note="Main fletcher"}},
 ["Clerics"]={{name="Grigory",note="Main cleric"}}
}

local categories={"Farmers","Fishermen","Librarians","Masons","Armourers","Weaponsmiths","Toolsmiths","Butchers","Leatherworkers","Cartographers","Shepherds","Fletchers","Clerics"}
local page="menu"
local currentCategory=nil

local function clear() monitor.clear(); monitor.setCursorPos(1,1) end
local function center(t,y)
 local w=select(1,monitor.getSize())
 if #t>w then t=t:sub(1,w) end
 monitor.setCursorPos(math.max(1,math.floor((w-#t)/2)+1),y); monitor.write(t)
end

local function menu()
 page="menu"; clear()
 center("VILLAGER REGISTRY",2); center("================",3)
 local x,y=2,5
 for _,c in ipairs(categories) do
  local t="[ "..c.." ]"
  if x+#t>51 then x=2;y=y+2 end
  monitor.setCursorPos(x,y);monitor.write(t);x=x+#t+2
 end
 center("Click a profession",13)
end

local function category(c)
 page="category";currentCategory=c;clear();center(c,2)
 for i,v in ipairs(villagers[c]) do
  monitor.setCursorPos(3,3+i*2);monitor.write("[ "..v.name.." ]")
 end
 monitor.setCursorPos(3,13);monitor.write("[ BACK ]")
end

local function villager(c,i)
 page="villager";clear()
 local v=villagers[c][i]
 center(v.name,2)
 monitor.setCursorPos(2,5);monitor.write("Profession: "..c)
 monitor.setCursorPos(2,7);monitor.write("Notes:")
 monitor.setCursorPos(2,8);monitor.write(v.note)
 monitor.setCursorPos(2,13);monitor.write("[ BACK ]")
end

menu()
while true do
 local _,_,x,y=os.pullEvent("monitor_touch")
 if page=="menu" then
  local px,py=2,5
  for _,c in ipairs(categories) do
   local t="[ "..c.." ]"
   if px+#t>51 then px=2;py=py+2 end
   if y==py and x>=px and x<=px+#t then category(c);break end
   px=px+#t+2
  end
 elseif page=="category" then
  if y>=5 and y<=11 then
   local i=math.floor((y-3)/2)
   if villagers[currentCategory][i] then villager(currentCategory,i) end
  elseif y>=12 then menu() end
 elseif page=="villager" and y>=12 then
  category(currentCategory)
 end
end
