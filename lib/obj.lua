local class = require("lib.class")
local vector = require("lib.brinevector")

local obj = class {
    init = function(self, 位置, 旋转, 缩放, 纹理)
        self.纹理 = 纹理
        self.位置 = 位置 or vector(0, 0)
        self.旋转 = 旋转 or 0 --用角度计算旋转
        self.缩放 = 缩放 or 1
    end,
    draw = function(self)
        love.graphics.draw(self.纹理, self.位置.x, self.位置.y, math.rad(self.旋转), self.缩放, self.缩放,
            self.纹理:getWidth() / 2, self.纹理:getHeight() / 2)
    end,
    debug = function(self, 相机)
    end,
}

return obj
