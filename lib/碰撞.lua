require("lib.brinevector")

local function 圆形与圆形相交(A半径, A位置, B半径, B位置)
    return (B位置 - A位置).length2 <= (A半径 + B半径) ^ 2
end

local function 矩形与矩形相交(A位置, A旋转, A宽高, B位置, B旋转, B宽高)
    local A角度, B角度 = math.rad(A旋转), math.rad(B旋转)
    local 中心差 = B位置 - A位置

    for _, 轴角度 in ipairs({ A角度, A角度 + math.pi / 2, B角度, B角度 + math.pi / 2 }) do
        local 轴余弦, 轴正弦 = math.cos(轴角度), math.sin(轴角度)
        local A相对角度, B相对角度 = 轴角度 - A角度, 轴角度 - B角度
        local 距离 = math.abs(中心差.x * 轴余弦 + 中心差.y * 轴正弦)
        local 投影和 =
            (math.abs(math.cos(A相对角度)) * A宽高.x + math.abs(math.sin(A相对角度)) * A宽高.y
                + math.abs(math.cos(B相对角度)) * B宽高.x + math.abs(math.sin(B相对角度)) * B宽高.y) / 2
        if 距离 > 投影和 then
            return false
        end
    end
    return true
end

local function 圆形与矩形相交(圆形半径, 圆形位置, 矩形宽高, 矩形位置, 矩形旋转)
    local 圆心 = (圆形位置 - 矩形位置):rotated(-math.rad(矩形旋转))
    return (圆心 - 圆心:clamp(-矩形宽高 / 2, 矩形宽高 / 2)).length2 <= 圆形半径 ^ 2
end

local 碰撞 = function(A类型, A位置, A旋转, A参数, B类型, B位置, B旋转, B参数)
    if A类型 == "圆形" and B类型 == "圆形" then
        return 圆形与圆形相交(A参数, A位置, B参数, B位置)
    elseif A类型 == "方形" and B类型 == "方形" then
        return 矩形与矩形相交(A位置, A旋转, A参数, B位置, B旋转, B参数)
    elseif A类型 == "方形" and B类型 == "圆形" then
        return 圆形与矩形相交(B参数, B位置, A参数, A位置, A旋转)
    elseif A类型 == "圆形" and B类型 == "方形" then
        return 圆形与矩形相交(A参数, A位置, B参数, B位置, B旋转)
    end
end

return 碰撞
