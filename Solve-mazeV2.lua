
-- Orientation: 0 = north, 1 = east, 2 = south, 3 = west
local dir = 0
local x, y = 0, 0   -- starting position
local visited = {}  -- memory: visited[x][y] = true
local function victory()
    print("We finished the maze!")
    turtle.up()
    for _ = 1,4 do
        turtle.turnRight()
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

local function markVisited(px, py)
    if not visited[px] then visited[px] = {} end
    visited[px][py] = true
end

local function haveVisited(px, py)
    return visited[px] and visited[px][py] == true
end

local function forward()
    while not turtle.forward() do
        turtle.dig()
        sleep(0.1)
    end
    
    -- update coordinates based on direction
    if dir == 0 then y = y + 1 end
    if dir == 1 then x = x + 1 end
    if dir == 2 then y = y - 1 end
    if dir == 3 then x = x - 1 end
end

local function back()
    turtle.back()
    if dir == 0 then y = y - 1 end
    if dir == 1 then x = x - 1 end
    if dir == 2 then y = y + 1 end
    if dir == 3 then x = x + 1 end
end

local function turnLeft()
    turtle.turnLeft()
    dir = (dir - 1) % 4
end

local function turnRight()
    turtle.turnRight()
    dir = (dir + 1) % 4
end

local function turnAround()
    turnRight()
    turnRight()
end

---------------------------------------------------------
-- Goal detection
---------------------------------------------------------

local function onGoal()
    local ok, data = turtle.inspectDown()
    if ok and data.name:find("yellow") then
        print("Standing on the yellow goal!")
        return true
    end
    return false
end

---------------------------------------------------------
-- DFS exploration function (recursive)
---------------------------------------------------------

local function explore()
    markVisited(x, y)

    if onGoal() then return true end

    -- Try 4 directions: forward, right, back, left
    for i = 1, 4 do
        -- If front is not blocked
        if not turtle.detect() then
            -- Compute coordinate of next tile
            local nx, ny = x, y
            if dir == 0 then ny = ny + 1 end
            if dir == 1 then nx = nx + 1 end
            if dir == 2 then ny = ny - 1 end
            if dir == 3 then nx = nx - 1 end

            -- Only go there if not visited yet
            if not haveVisited(nx, ny) then
                forward()
                
                if explore() then return true end
                -- else backtrack:
                back()
            end
        end

        -- Try next direction by turning right
        turnRight()
    end

    return false
end

---------------------------------------------------------
-- MAIN PROGRAM
---------------------------------------------------------

turtle.refuel()

print("Solving maze with DFS…")
local result = explore()

if result then
    print("Maze solved successfully!")
end
while true do
    local done = look()
    if done then
        return
    end
end
