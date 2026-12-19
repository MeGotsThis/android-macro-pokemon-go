local function findStatusBarHeight(colors, screenHeight)
    local topColor = colors[1]

    for y = 1, screenHeight - 1 do
        if not colors[y + 1]:isEqual(topColor) then
            return y
        end
    end
end

local function findNavigationBarHeight(colors, screenHeight)
    local bottomColor = colors[screenHeight]

    for y = screenHeight - 2, 0, -1 do
        if not colors[y + 1]:isEqual(bottomColor) then
            return screenHeight - 1 - y
        end
    end
end

local function SetupToolBar()
    Toolbar:setPosition(Screen:width(), math.floor(Screen:height() / 2))
end

function Main()
    SetupToolBar()

    local screenHeight = Screen:height()
    local points = {}

    for y = 0, screenHeight - 1 do
        points[#points + 1] = Point(0, y)
    end

    local colors = Screen:getColors(points)
    local statusBarHeight = findStatusBarHeight(colors, screenHeight)
    local navigationBarHeight = findNavigationBarHeight(colors, screenHeight)

    local statusText = statusBarHeight and (statusBarHeight .. " px") or "not found"
    local navigationText = navigationBarHeight and (navigationBarHeight .. " px") or "not found"
    Utils:alert(
        "Status bar: " .. statusText .. "\nNavigation bar: " .. navigationText,
        "System Bar Heights"
    )
end

Main()