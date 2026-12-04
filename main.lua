local vector = require("lib.brinevector")
local camera = require("lib.camera")
local 瓦片 = require("lib.瓦片")
local obj = require("lib.obj")

local 相机 = camera.new(600, 400)
local 鼠标

local T = {
    {
        纹理 = "data/图片/瓦片.png",
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 1,
        碰撞 = {
            "方形",
            {64, 64} -- 宽高
        }
    },
    {
        纹理 = "data/图片/球.png",
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 0.62,
        碰撞 = {
            "圆形",
            52 -- 半径
        }
    },
    {
        纹理 = "data/图片/球.png",
        位置 = vector(0, 0),
        旋转 = 0,
        大小 = 0.62,
        碰撞 = nil -- 无碰撞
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

function love.load()
    瓦片:load(T, 地图, 地图宽高, 瓦片宽高)
    local 角色纹理 = love.graphics.newImage("data/图片/球.png")
    鼠标 = obj:new(vector(0, 0), 0, 1, 角色纹理, { 类型 = "圆形", 半径 = 4 })
end

function love.update(dt)
    鼠标.位置.x, 鼠标.位置.y = 相机:mousePosition()
    瓦片:update(dt)
    相机:lockPosition(0, 0, camera.smooth.damped(6))
end

function love.draw()
    相机:draw(function()
        瓦片:debug(相机)
        瓦片:drawAll(相机)
        鼠标:debug(相机)
        obj:drawAll()
    end)

    love.graphics.print(love.timer.getFPS(), 20, 20)
    love.graphics.print(tostring(瓦片:地图碰撞(鼠标)), 20, 40)
end
