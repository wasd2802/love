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

local 创建区块 = function()
    区块 = {}
    return 区块
end

local 在窗口中 = function(位置, 宽高, 旋转, 相机)
    local 窗口位置 = vector(相机:position())
    local 窗口宽高 = vector(love.graphics.getWidth(), love.graphics.getHeight()) / 相机.scale

    local 碰撞和半径 = 宽高

    if not vector.isvector(宽高) then
        碰撞和半径 = vector(宽高, 宽高)
    end

    return 碰撞("方形", 位置, 旋转, 碰撞和半径, "方形", 窗口位置, -math.deg(相机.rot), 窗口宽高)
end

local 地图分区 = function(瓦片纹理, 地图数据, 地图宽高, 瓦片宽高, 区块宽高)
    local 区块组 = {}
    for y = 1, 地图宽高.y, 区块宽高.y do
        区块组[y] = {}
        for x = 1, 地图宽高.x, 区块宽高.x do
            区块组[y][x] = 创建区块()
        end
    end
    return 区块组
end

local 批量渲染 = function(区块, 相机)
    for id = 1, #区块 do
        if 在窗口中(区块) then
            
        end
    end
end

local 瓦片 = class {
    init = function(self, 瓦片数据, 地图数据, 地图宽高, 瓦片宽高)
        self.地图 = 地图数据
        self.地图宽高 = 地图宽高
        self.瓦片宽高 = 瓦片宽高
        self.瓦片纹理 = 加载瓦片纹理(瓦片数据)
        self.区块 = 地图分区(self.瓦片纹理, self.地图, 地图宽高, 瓦片宽高, vector(20, 20))
    end,
    update = function(self, dt)
    end,
    draw = function(self, 相机)
        批量渲染(self.区块, 相机)
    end,
    debug = function(self, 相机)
    end,
    地图碰撞 = function(self, 相机)
        return false
    end,
}

return 瓦片
