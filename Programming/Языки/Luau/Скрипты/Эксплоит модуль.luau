local exploit = {}

exploit.iscclosure = newcclosure(function(func)
   return debug.info(func, "s") == "[C]"
end)

exploit.islclosure = newcclosure(function(func)
   return debug.info(func, "s") ~= "[C]"
end)

exploit.getcallingscript = newcclosure(function()
   if getfenv then
      return getfenv(0).script
   else
      return script
   end 
end)

exploit.getfflag = newcclosure(function(name)
   local success, res = pcall(function()
      return settings():GetFFlag(name)
   end)
   
   if success then
     return res
   else
     error("This flag does not exist", 0)
   end
end)

exploit.setfflag = newcclosure(function(name, value)
   local str = string.format("{'%s': '%s'}", name, value)
   settings():SetFFlagOverrides(str)
end)

exploit.getfpscap = newcclosure(function()
   return exploit.getfflag("TaskSchedulerTargetFps")
end)

exploit.setfpscap = newcclosure(function(cap)
   exploit.setfflag("TaskSchedulerTargetFps", tostring(cap))
end)

exploit.compareinstances = newcclosure(function(inst1, inst2)
   return (inst1:GetDebugId() == inst2:GetDebugId())
end)

exploit.isnetworkowner = newcclosure(function(part)
   return (part.ReveiveAge == 0 and gethiddenproperty(part, "NetworkIsSleeping") == false)
end)

exploit.getsimulationradius = newcclosure(function()
   return game.Players.LocalPlayer.SimulationRadius
end)

exploit.setsimulationradius = newcclosure(function(radius)
   game.Players.LocalPlayer.SimulationRadius = radius
end)

exploit.getproperties = newcclosure(function(obj)
   local ra = game:GetService("ReflectionService"):GetPropertiesOfClass(obj.ClassName)
   local result = table.create(#ra)
   
   for index, value in ra do
     local s, r = pcall(function() return obj[value.name] end)
     result[value.name] = (s == true and r) or nil
   end
   return result
end)

exploit.ishiddenproperty = newcclosure(function(obj, property)
   local success = pcall(function()
      return obj[property]
   end)
   
   if not success then
      local suc = pcall(function()
         return gethiddenproperty(obj, property)
      end)
      return suc
   end
   return false
end)

exploit.gethiddenproperties = newcclosure(function(obj)

end)

exploit.getgc = newcclosure(function(include_tables)
   -- it is impossible on Lua and LuaU
   return {}
end)

exploit.getreg = newcclosure(function()
   -- i don't know how make this
   return {}
end)

exploit.identifyexecutor = newcclosure(function()
   return "Exploit"
end)

exploit.getexecutorname = newcclosure(function()
   return "Exploit 1"
end)

exploit.isluau = newcclosure(function()
   local success = pcall(function()
      for _, _ in {} do end
   end)
   return success 
end)

exploit.request = newcclosure(function(options)
   return game:GetService("HttpService"):RequestAsync(options)
end)

exploit.getinstances = newcclosure(function()
   return game:GetDescendants()
end)

exploit.getscripts = newcclosure(function()
   local mom = {}
   for _, scr in game:GetDescendants() do
      if scr:IsA("LuaSourceContainer") then
         table.insert(mom, src)
      end
   end
   return mom
end)

exploit.fireproximityprompt = newcclosure(function(prox)
   prox:InputHoldBegin()
   prox:InputHoldEnd()
end)

exploit.isreadonly = newcclosure(function(tabl)
   return table.isfrozen(tabl)
end)

exploit.getrawmetatable = newcclosure(function(tabl)
   return debug.getmetatable(tabl)
end)

exploit.setrawmetatable = newcclosure(function(tabl, meta)
   debug.setmetatable(tabl, meta)
end)

exploit.checkcaller = newcclosure(function()
   if not exploit.getcallingscript():IsDescendantOf(game) then
      return true
   end
   return false
end)

exploit.randomstring = newcclosure(function(length, mode)
   length = length or 15
   mode = mode or "aAd"
   modes = {}
   local result = table.create(length)
   
   if mode:find("a") or mode:find("l") then
      table.insert(modes, "abcdefghijklmnopqrstuvwxyz")
   end if mode:find("A") or mode:find("u") then
      table.insert(modes, "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
   end if mode:find("d") then
      table.insert(modes, "0123456789")
   end if mode:find("p") then
      table.insert(modes, "!\"#$%&\'()*+,-./:;<=>?@[\\]^_`{|}~")
   end
   
   modes = table.concat(modes)
   for i = 1, length do
      local random = math.random(1, #modes)
      result[i] = modes:sub(random, random)
   end
   
   return table.concat(result)
end)

exploit.getactors = newcclosure(function()
   local am = {}
   for _, m in game:GetDescendants() do
      if m:IsA("Actor") then
         table.insert(am, m)
      end
   end
   return am
end)

exploit.getcurrentactor = newcclosure(function()
   return exploit.getcallingscript():GetActor()
end)

exploit.keypress = newcclosure(function(button)
  game:GetService("VirtualInputManager"):SendKeyEvent(true, button, false, game)
  game:GetService("VirtualInputManager"):SendKeyEvent(false, button, false, game)
end)

--[[
exploit.keyrelease
exploit.mouse1press
exploit.mouse1click 
exploit.mouse1release
exploit.mouse2press
exploit.mouse2click
exploit.mouse2release
]]--

exploit.getspecialinfo = newcclosure(function(obj)
   local result = {}
   
   if obj:IsA("MeshPart") then
      result["PhysicsData"] = gethiddenproperty(obj, "PhysicsData")
      result["InitialSize"] = gethiddenproperty(obj, "InitialSize")
   elseif obj:IsA("UnionOperation") then
      result["AssetId"] = gethiddenproperty(obj, "AssetId")
      result["ChildData"] = gethiddenproperty(obj, "ChildData")
      result["FormFactor"] = gethiddenproperty(obj, "FormFactor")
      result["InitialSize"] = gethiddenproperty(obj, "InitialSize")
   elseif obj:IsA("Terrain") then
      result["SmoothGrid"] = gethiddenproperty(obj, "SmoothGrid")
      result["MaterialColors"] = gethiddenproperty(obj, "MaterialColors")
   end 
   
   return result or nil
end)

exploit.is_cached = newcclosure(function(obj)
   return table.find(getreg(), obj)
end)

table.freeze(exploit)
return exploit 
