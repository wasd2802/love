local vector = require("lib.brinevector")
local camera = require("lib.camera")
local 瓦片 = require("lib.瓦片")
local 碰撞 = require("lib.碰撞")

local 相机 = camera.new(600, 400)
local 字体 = love.graphics.newFont("data/字体/NotoSansSC-light.ttf", 20, "normal")

local 瓦片数据 = {
    {
        纹理 = "data/图片/瓦片.png",
        图层 = 0,
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 1,
        类型 = "方形",
        宽高 = {64, 64}
    },
    {
        纹理 = "data/图片/球.png",
        图层 = 1,
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 0.62,
        类型 = "圆形",
        半径 = 52
    },
    {
        纹理 = "data/图片/球.png",
        图层 = -1,
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 0.62,
        类型 = nil,
        半径 = 52
    },
}

local 地图 = {
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
    { 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1 },
    { 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1 },
    { 1, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 0, 1 },
    { 1, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1 },
    { 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1 },
    { 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1 },
}

local 地图宽高 = vector(24, 12)
local 瓦片宽高 = vector(64, 64)

local 碰撞中 = false
local 测试 = {
    固定位置 = vector(0, 160),
    旋转位置 = vector(112, 160),
    宽高 = vector(100, 100),
    旋转角度 = 0
}

function love.load()
    场景 = 瓦片(瓦片数据, 地图, 地图宽高, 瓦片宽高)

    love.graphics.setFont(字体)
end

function love.update(dt)
    测试.旋转角度 = (测试.旋转角度 + 60 * dt) % 360
    碰撞中 = 碰撞(
        "方形", 测试.旋转位置, 测试.旋转角度, 测试.宽高,
        "方形", 测试.固定位置, 0, 测试.宽高
    )

    场景:update(dt)
    相机:lockPosition(0, 0, camera.smooth.damped(6))
end

function love.draw()
    相机:draw(function()
        场景:draw(相机)
        场景:debug(相机)

        if 碰撞中 then
            love.graphics.setColor(0.25, 1, 0.35)
        else
            love.graphics.setColor(0.25, 0.75, 1)
        end
        love.graphics.push()
        love.graphics.translate(测试.固定位置.x, 测试.固定位置.y)
        love.graphics.rectangle("line", -测试.宽高.x / 2, -测试.宽高.y / 2, 测试.宽高.x,
            测试.宽高.y)
        love.graphics.pop()
        love.graphics.push()
        love.graphics.translate(测试.旋转位置.x, 测试.旋转位置.y)
        love.graphics.rotate(math.rad(测试.旋转角度))
        love.graphics.rectangle("line", -测试.宽高.x / 2, -测试.宽高.y / 2, 测试.宽高.x,
            测试.宽高.y)
        love.graphics.pop()
        love.graphics.setColor(1, 1, 1)
    end)

    love.graphics.print(love.timer.getFPS(), 20, 20)
    love.graphics.print(
        "碰撞: " .. (碰撞中 and "YES" or "NO"),
        20, 40
    )
end
