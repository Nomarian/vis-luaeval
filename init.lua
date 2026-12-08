
--[[
Synopsis:
	Creates command that evals a lua string

Use:
	require"vis.luaeval"() -- runs .Register()
	/RETURN/ for details
--]]

---------------------

local M = {} -- export

local -- localized from _G, use V > A
	_G, pcall, load, setmetatable, error, table, rawset
	= _G, pcall, load, setmetatable, error, table, rawset

local -- shortcuts
	concat, vis
	= table.concat, _G.vis

local errmt = function () error("ERROR", 2) end
local _ENV = setmetatable({},{__index = errmt, __newindex = errmt})

---------------------

local NAME = "luaeval"
local HELP = "evals lua code"

local mt =
	{ __index = _G
	, __newindex = rawset
	}

local Command = function (argv, force, win, selection, range)
	local env = setmetatable
	( -- uses ENV mimics _G and adds ... to it
		{ argv = argv
		, force = force
		, win = win
		, selection = selection
		, range = range
		}
	,	mt
	)
	local status, msg = pcall(
		load(
			concat(argv, " "), "luaeval", "t", env
	)	)
	if not status then
		vis:message(
			('luaeval: %s'):format(msg)    )
	end
end

local function Register()
	vis:command_register(NAME, Command, HELP)
end

--------------------- RETURN
M.Command = Command
M.Register = Register
return setmetatable(M, {__call = Register})
