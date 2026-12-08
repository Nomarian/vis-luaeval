# Eval

Creates an eval command for lua

## Install

use erf vis-plugins or move init.lua to $HOME/.config/vis/luaeval.lua and require it in your visrc.lua or this

```
vispath=$HOME/.config/vis
visluadir=$vispath/vis
mkdir -p $visluadir
git clone https://github.com/Nomarian/vis-luaeval $visluadir/luaeval
echo 'require"vis.luaeval"()' >> $vispath/visrc.lua
```

## Usage

on vis, a luaeval command is created, use :luaeval <LUACODE>

```
:luaeval vis:message"hello world"
```
