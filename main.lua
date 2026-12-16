local vector = require("lib.brinevector")
local camera = require("lib.camera")
local 瓦片 = require("lib.瓦片")
local 碰撞 = require("lib.碰撞")
local obj = require("lib.obj")

local 相机 = camera.new(600, 400)
local 字体 = love.graphics.newFont("data/字体/NotoSansSC-Regular.ttf", 14, "light")

local 瓦片数据 = {
    {
        纹理 = "data/图片/瓦片.png",
        图层 = 0,
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 1,
        类型 = "方形",
        宽高 = { 64, 64 }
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

function love.load()
    love.graphics.setFont(字体)

    场景 = 瓦片(瓦片数据, 地图, 地图宽高, 瓦片宽高)
    鼠标 = obj(vector(0, 0), 0, 1, "data/图片/球.png", "圆形", 52)
end

function love.update(dt)
    场景:update(dt)
    相机:lockPosition(0, 0, camera.smooth.damped(6))
    鼠标.位置 = vector(相机:mousePosition())
end

function love.draw()
    相机:draw(function()
        场景:draw(相机)
        场景:debug(相机)
        鼠标:debug(相机)
    end)

    love.graphics.print(love.timer.getFPS(), 20, 20)
    love.graphics.print(
        "碰撞: " .. (碰撞中 and "YES" or "NO"),
        20, 40
    )
end
