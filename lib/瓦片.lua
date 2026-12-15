local obj = require("lib.obj")
local class = require("lib.class")
local vector = require("lib.brinevector")
local 碰撞 = require("lib.碰撞")

local 瓦片缓存 = {}

local 加载瓦片纹理 = function(瓦片数据)
    local 瓦片纹理 = {}
    for i = 1, #瓦片数据 do
        local 纹理路径 = 瓦片数据[i].纹理
        local 纹理 = 瓦片缓存[纹理路径]

        if not 纹理 then
            纹理 = love.graphics.newImage(纹理路径)
            瓦片缓存[纹理路径] = 纹理
        end

        瓦片纹理[i] = 纹理
    end
    return 瓦片纹理
end

local 在窗口中 = function(位置, 宽高, 旋转, 相机)
    local 窗口位置 = vector(相机:position())
    local 窗口宽高 = vector(love.graphics.getWidth(), love.graphics.getHeight()) / 相机.scale

    local 碰撞和半径 = 宽高

    if not vector.isVector(宽高) then
        碰撞和半径 = vector(宽高, 宽高)
    end

    return 碰撞("方形", 位置, 旋转, 碰撞和半径, "方形", 窗口位置, -math.deg(相机.rot), 窗口宽高)
end

local 批量渲染 = function(self, 相机)
    for y, 行 in ipairs(self.地图) do
        for x, 瓦片 in ipairs(行) do
            if 瓦片 and 瓦片 > 0 then
                local 位置 = vector(x - 1, y - 1) * self.瓦片宽高
                if 在窗口中(位置 + self.瓦片宽高 / 2, self.瓦片宽高, 45, 相机) then
                    love.graphics.draw(self.瓦片纹理[瓦片], 位置.x, 位置.y)
                end
            end
        end
    end
end

local 瓦片 = class {
    init = function(self, 瓦片数据, 地图数据, 地图宽高, 瓦片宽高)
        self.地图 = 地图数据
        self.地图宽高 = 地图宽高
        self.瓦片宽高 = 瓦片宽高
        self.瓦片纹理 = 加载瓦片纹理(瓦片数据)
    end,
    update = function(self, dt)
    end,
    draw = function(self, 相机)
        批量渲染(self, 相机)
    end,
    debug = function(self, 相机)
    end,
    地图碰撞 = function(self, 相机)
        return false
    end,
}

return 瓦片
