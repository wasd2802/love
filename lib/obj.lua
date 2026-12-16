local class = require("lib.class")
local vector = require("lib.brinevector")
local 碰撞检测 = require("lib.碰撞")

local obj = class {
    init = function(self, 位置, 旋转, 缩放, 纹理, 类型, 碰撞参数)
        self.纹理 = 纹理
        self.位置 = 位置 or vector(0, 0)
        self.旋转 = 旋转 or 0 --用角度计算旋转
        self.缩放 = 缩放 or 1
        self.类型 = 类型
        self.碰撞中 = false
        if 类型 == "圆形" then
            self.半径 = 碰撞参数
        elseif 类型 == "方形" then
            self.宽高 = vector(碰撞参数.x or 碰撞参数[1], 碰撞参数.y or 碰撞参数[2])
        end
    end,
    draw = function(self)
        love.graphics.draw(self.纹理, self.位置.x, self.位置.y, math.rad(self.旋转), self.缩放, self.缩放,
            self.纹理:getWidth() / 2, self.纹理:getHeight() / 2)
    end,
    碰撞 = function(self, 其他对象)
        return 碰撞检测(
            self.类型, self.位置, self.旋转, self.半径 or self.宽高,
            其他对象.类型, 其他对象.位置, 其他对象.旋转, 其他对象.半径 or 其他对象.宽高
        ) == true
    end,
    debug = function(self, 相机)
        if self.类型 ~= "圆形" and self.类型 ~= "方形" then
            return
        end

        love.graphics.push("all")
        love.graphics.setColor(0, 1, 0, 0.8)
        if 相机 and 相机.scale ~= 0 then
            love.graphics.setLineWidth(1 / 相机.scale)
        end

        if self.类型 == "圆形" then
            love.graphics.circle("line", self.位置.x, self.位置.y, self.半径)
        else
            love.graphics.push()
            love.graphics.translate(self.位置.x, self.位置.y)
            love.graphics.rotate(math.rad(self.旋转))
            love.graphics.rectangle(
                "line",
                -self.宽高.x / 2,
                -self.宽高.y / 2,
                self.宽高.x,
                self.宽高.y
            )
            love.graphics.pop()
        end

        love.graphics.pop()
    end,
}

return obj
