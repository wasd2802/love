local obj = require("lib.obj")
local class = require("lib.class")
local vector = require("lib.brinevector")

local 加载瓦片纹理 = function(瓦片数据)
end

local 瓦片 = class {
    init = function(self, 瓦片数据, 地图数据, 地图宽高, 瓦片宽高)
        self.瓦片纹理 = {}
        self.瓦片缓存 = {}
        for i = 1, #瓦片数据 do
            local 纹理路径 = 瓦片数据[i].纹理
            local 纹理 = self.瓦片缓存[纹理路径]

            if not 纹理 then
                纹理 = love.graphics.newImage(纹理路径)
                self.瓦片缓存[纹理路径] = 纹理
            end

            self.瓦片纹理[i] = 纹理
        end

        self.地图 = 地图数据
        self.地图宽高 = 地图宽高
        self.瓦片宽高 = 瓦片宽高


    end,
    draw = function(self)
    end,
}

return 瓦片
