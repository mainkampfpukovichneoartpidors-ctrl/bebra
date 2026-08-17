local monitor = peripheral.find("monitor")
monitor.setTextScale(0.5)

local villagers = {
 ["Фермеры"]={{name="Иван",note="Главный фермер"},{name="Пётр",note="Запасной фермер"}},
 ["Рыбаки"]={{name="Сергей",note="Основной рыбак"},{name="Максим",note="Запасной"}},
 ["Библиотекари"]={{name="Дмитрий",note="Починка"},{name="Роман",note="Эффективность V"}},
 ["Каменщики"]={{name="Андрей",note="Главный каменщик"},{name="Никита",note="Запасной"}},
 ["Бронники"]={{name="Влад",note="Алмазная броня"}},
 ["Оружейники"]={{name="Артур",note="Алмазный меч"}},
 ["Инструментальщики"]={{name="Михаил",note="Алмазная кирка"}},
 ["Мясники"]={{name="Олег",note="Основной мясник"}},
 ["Кожевники"]={{name="Илья",note="Кожевник"}},
 ["Картографы"]={{name="Виктор",note="Карты"}},
 ["Пастухи"]={{name="Стас",note="Пастух"}},
 ["Лучники"]={{name="Егор",note="Основной лучник"}},
 ["Священники"]={{name="Григорий",note="Главный священник"}}
}

local categories={"Фермеры","Рыбаки","Библиотекари","Каменщики","Бронники","Оружейники","Инструментальщики","Мясники","Кожевники","Картографы","Пастухи","Лучники","Священники"}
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
 center("РЕЕСТР ЖИТЕЛЕЙ",2); center("================",3)
 local x,y=2,5
 for _,c in ipairs(categories) do
  local t="[ "..c.." ]"
  if x+#t>51 then x=2;y=y+2 end
  monitor.setCursorPos(x,y);monitor.write(t);x=x+#t+2
 end
 center("Нажмите на профессию",13)
end

local function category(c)
 page="category";currentCategory=c;clear();center(c,2)
 for i,v in ipairs(villagers[c]) do
  monitor.setCursorPos(3,3+i*2);monitor.write("[ "..v.name.." ]")
 end
 monitor.setCursorPos(3,13);monitor.write("[ НАЗАД ]")
end

local function villager(c,i)
 page="villager";clear()
 local v=villagers[c][i]
 center(v.name,2)
 monitor.setCursorPos(2,5);monitor.write("Профессия: "..c)
 monitor.setCursorPos(2,7);monitor.write("Заметка:")
 monitor.setCursorPos(2,8);monitor.write(v.note)
 monitor.setCursorPos(2,13);monitor.write("[ НАЗАД ]")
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
