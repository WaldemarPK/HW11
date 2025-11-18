
local function victory()
    print("We finished the maze!")
    turtle.up()
    for _ = 1,4 do
        turtle.turnRight()
    end    
end

local function right()
	local right turtle.turnRight()
	
	if turtle.detect() then
		turtle.turnLeft()
		if turtle.detect() then
			turtle.turnRight()
			turtle.turnRight()
			else
			end
		else
		end
end

local function look()
    local ok, data = turtle.inspectDown()
    
    if ok and data.name:find("green") then
        print("At start")
    end
    
    if ok and data.name:find("yellow") then
      victory()
      return true
    end  
    
    return false
end
turtle.refuel(10)
if turtle.getFuelLevel() < 10 then
    print("Insert fuel in slot 1")
    return
end

while true do
    local done = look()
    if done then
        return
    end
    turtle.forward() 

    if right() then
        turtle.turnRight()
        turtle.back()
    else
    end
end

