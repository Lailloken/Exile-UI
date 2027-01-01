Gui_AddTooltip(hwnd, tooltip)
{
	local
	global vars

	If !vars.linux
		Return
	vars.hwnd.help_tooltips[tooltip] := hwnd
}

Gui_Animate(mode, hwnd)
{
	local
	global vars, settings

	multi := (mode = "close" ? -1 : 1)
	Loop 10
	{
		WinSet, TransColor, % "Purple " (mode = "close" ? 255 : settings.general.animations.trans) + multi * A_Index * 20, % "ahk_id " hwnd
		Sleep, % 15
	}
}

Gui_BackgroundPanel(HWND, rounded_corners := "[]", radius := "", border := "[]", color := 0, draw_img := "")
{
	local
	global vars, settings
	static brushes := {}

	override := InStr(rounded_corners.5 . rounded_corners, "override")
	cButtons := settings.general.cButtons, cButtons2 := settings.general.cButtons2, slop := settings[(override ? "leveltracker" : "general")].slop, contrast := settings.general.contrast
	If (rounded_corners.5 != "override") ;"override" is a temporary band-aid fix so the design toggle in the act-tracker section overrides the (currently hidden) global toggle
		If (rounded_corners = "override") || slop && (rounded_corners = 1)
			rounded_corners := [1, 1, 1, 1]
		Else If !settings.general.slop || !IsObject(rounded_corners)
			rounded_corners := [0, 0, 0, 0]

	If InStr(border, "push ")
		push := StrReplace(border, "push ")
	Else If InStr(border, "insert ")
		insert := StrReplace(border, "insert ")
	Else If IsObject(border)
		insert := border.1, push := border.2, border := "[]"

	If Blank(color)
		color := 0
	trans := (StrLen(color) > 6)

	If border && IsNumber(border)
		resize := border
	Else resize := 0

	If IsObject(HWND)
	{
		If IsNumber(HWND.2) && IsNumber(HWND.3)
			size := {"w": HWND.2, "h": HWND.3}, no_bg := HWND.1
		HWND := HWND.1, no_resize := 1
	}

	If !IsObject(size)
	{
		WinGet, is_window, ControlListHwnd, ahk_id %HWND%
		size := LLK_WinGetPos(HWND), size.h += (is_window || no_resize ? 0 : 2 + resize)
	}

	If !IsObject(border)
	{
		border := []
		Loop, % Max(1 + (contrast ? 0 : 1), settings[(override ? "leveltracker" : "general")].fHeight//10)
			border.Push(!Blank(insert) ? insert : cButtons2)

		If !Blank(push)
			border.Push(push)
		Else If contrast && color && (color != cButtons2) && (color != border[border.MaxIndex()])
			border.Push(0)
		Else If !color
			border.Push(cButtons)
	}

	border.Push(RGB_Middle(color, border[border.MaxIndex()]))

	If !IsNumber(radius)
		radius := Ceil(is_window ? Min(size.h, size.w)/30 : (size.h - (no_resize ? 0 : 2))/3)

	pBitmap := Gdip_CreateBitmap(size.w, size.h), G := Gdip_GraphicsFromImage(pBitmap,, (is_window || no_bg ? 3 : 4)), Gdip_SetPixelOffsetMode(G, 4)
	If !brushes[0]
		brushes[0] := Gdip_BrushCreateSolid(0xFF000000), brushes["800080"] := Gdip_BrushCreateSolid(0xFF800080)
	If !no_bg && LLK_HasVal(rounded_corners, 1)
		Gdip_FillRectangle(G, brushes[(!is_window ? 0 : "800080")], 0, 0, size.w, size.h)

	For index, hex in border
	{
		If !Blank(hex_prev) && (hex_prev = hex) && (!is_window || is_window && aa)
			Continue
		If !brushes[hex]
			brushes[hex] := Gdip_BrushCreateSolid(0xFF . hex)
		If (is_window || no_bg) && (index > 1 && !aa)
			Gdip_SetSmoothingMode(G, 4), aa := 1
		offset := index - 1
		Gdip_FillRoundedRectangle(g, brushes[hex], offset, offset, size.w - 2*offset, size.h - 2*offset, Max(1, radius - offset), (slop && border.Count() > 2 && index >= border.Count() - 1 ? [1, 1, 1, 1] : rounded_corners))
		hex_prev := hex
	}
	If !brushes[color]
		brushes[color] := Gdip_BrushCreateSolid(trans ? color : 0xFF . color)

	If trans || no_bg
		Gdip_SetCompositingMode(G, 1), Gdip_SetSmoothingMode(G, 3)
	If (color != border[border.MaxIndex()])
		Gdip_FillRoundedRectangle(g, brushes[color], border.Count(), border.Count(), size.w - 2*border.Count(), size.h - 2*border.Count(), Max(1, radius - border.Count()), (slop ? [1, 1, 1, 1] : rounded_corners))

	If draw_img && FileExist(draw_img)
	{
		pBitmap_draw := Gdip_CreateBitmapFromFile(draw_img), resized := Gdip_ResizeBitmap(pBitmap_draw, size.w - radius, 10000, 1, 7, 1), Gdip_DisposeBitmap(pBitmap_draw), pBitmap_draw := resized
		Gdip_DrawImageFast(G, pBitmap_draw, radius//2, radius//2), Gdip_DisposeBitmap(pBitmap_draw)
	}
	hBitmap := Gdip_CreateHBITMAPFromBitmap(pBitmap), Gdip_DisposeImage(pBitmap), Gdip_DeleteGraphics(G)
	Return hBitmap
}

Gui_BackgroundWindow(gui_name, width, height, radius, margin, trans) ;currently unused
{
	local
	global vars, settings

	Gui, %gui_name%: New, -Caption +E0x80000 +E0x20 +LastFound +AlwaysOnTop +ToolWindow HWNDhwnd_window
	Gui, %gui_name%: Show, NA

	hbm := CreateDIBSection(width, height), hdc := CreateCompatibleDC(), obm := SelectObject(hdc, hbm), G := Gdip_GraphicsFromHDC(hdc)
	Gdip_SetSmoothingMode(G, 4), Gdip_SetPixelOffsetMode(G, 4)
	pBrush := Gdip_BrushCreateSolid(0xFF646464), pBrush2 := Gdip_BrushCreateSolid(0xFF000000)

	Gdip_FillRoundedRectangle(G, pBrush, 0, 0, width, height, radius)
	Gdip_FillRoundedRectangle(G, pBrush2, margin, margin, width - 2*margin, height - 2*margin, radius - 2)

	Gdip_DeleteBrush(pBrush), Gdip_DeleteBrush(pBrush2)
	UpdateLayeredWindow(hwnd1, hdc, 0, 0, width, height, trans)

	SelectObject(hdc, obm), DeleteObject(hbm), DeleteDC(hdc), Gdip_DeleteGraphics(G)
	Return hwnd_window
}

Gui_CheckBounds(ByRef xPos, ByRef yPos, width, height)
{
	local
	global vars, settings

	xPos := (xPos < vars.monitor.x) ? vars.monitor.x : (xPos + width >= vars.monitor.x + vars.monitor.w ? vars.monitor.x + vars.monitor.w - width : xPos)
	yPos := (yPos < vars.monitor.y) ? vars.monitor.y : (yPos + height >= vars.monitor.y + vars.monitor.h ? vars.monitor.y + vars.monitor.h - height : yPos)
}

Gui_ClientFiller(mode := "") ;creates a black full-screen GUI to fill blank space between the client and monitor edges when using custom resolutions
{
	local
	global vars, settings

	If Blank(mode)
	{
		Gui, ClientFiller: New, % "-DPIScale -Caption +ToolWindow +LastFound" (settings.general.ClientFillerTaskbar ? " +AlwaysOnTop" : "") " HWNDhwnd"
		Gui, ClientFiller: Color, Black
		Gui, ClientFiller: Margin, 0, 0
		WinSet, TransColor, Fuchsia
		Gui, ClientFiller: Add, Progress, % "Disabled BackgroundFuchsia x" (settings.general.ClientFillerSplit ? 0 : vars.client.x - vars.monitor.x) " y" vars.client.y - vars.monitor.y " w" (settings.general.ClientFillerSplit ? vars.monitor.w : vars.client.w) " h" vars.client.h, 0
		If settings.general.ClientFillerSplit
		{
			Gui, ClientFiller: Add, Progress, % "Disabled BackgroundFuchsia x0 y0 w" (vars.client.x - vars.monitor.x) " h" vars.monitor.h
			Gui, ClientFiller: Add, Progress, % "Disabled BackgroundFuchsia x" (vars.client.x - vars.monitor.x) + vars.client.w " y0 w" (vars.monitor.w - vars.client.w - (vars.client.x - vars.monitor.x)) " h" vars.monitor.h
		}
		vars.hwnd.ClientFiller := hwnd
	}
	Else If (mode = "show")
	{
		WinSet, AlwaysOnTop, On, % "ahk_id " vars.hwnd.poe_client
		Gui, ClientFiller: Show, % "NA x" vars.monitor.x " y" vars.monitor.y . (settings.general.ClientFillerTaskbar ? " w" vars.monitor.w " h" vars.monitor.h : " Maximize")
		WinWait, % "ahk_id " vars.hwnd.ClientFiller
		WinSet, AlwaysOnTop, Off, % "ahk_id " vars.hwnd.poe_client
	}
}

Gui_CreateGraph(width, height, graph, color)
{
	local
	global vars, settings
	static brush, pen

	wPen := Ceil(height/80)
	If !IsObject(brush)
		brush := {"black": Gdip_BrushCreateSolid(0xFF000000)}, pen := {"baseline": Gdip_CreatePen(0xFFFFFFFF, 1)}

	hbmBitmap := CreateDIBSection(width, height), hdcBitmap := CreateCompatibleDC(), obmBitmap := SelectObject(hdcBitmap, hbmBitmap), gBitmap := Gdip_GraphicsFromHDC(hdcBitmap)
	Gdip_FillRectangle(gBitmap, brush.black, 0, 0, width, height)

	wMargins := Round(width/40), hMargins := Round(height/20), width2 := width - 2*wMargins, height2 := height - 2*hMargins, line := []
	If !pen[color]
		pen[color] := Gdip_CreatePen(0xFF . color, wPen)
	If !brush[color]
		brush[color] := Gdip_BrushCreateSolid(0xFF . color)

	min := max := running := 0
	For index, val in graph
		running += val, min := (running < min ? running : min), max := (running > max ? running : max)

	xScale := Floor(width2 / graph.Count()), yScale := Round(height2 / (max + Abs(min)), 4)
	baseline := hMargins + max * yScale, running := 0, line.InsertAt(1, wMargins, baseline)
	Gdip_DrawCurve(gBitmap, pen.baseline, [wMargins, baseline, width - wMargins, baseline])
	Gdip_SetSmoothingMode(gBitmap, 4)
	For index, val in graph
	{
		running += val, line.Push(index * xScale), line.Push(baseline - running * yScale)
		Gdip_FillRectangleC(gBitmap, brush[color], index * xScale, baseline - running * yScale, wPen)
	}

	Gdip_DrawCurve(gBitmap, pen[color], line, 0)

	SelectObject(hdcBitmap, obmBitmap), DeleteDC(hdcBitmap), Gdip_DeleteGraphics(gBitmap)
	Return hbmBitmap
}

Gui_DropDownList(object, coord_array, align := "", altsubmit := 0, prev_align := "Center")
{
	local
	global vars, settings, json

	type := object.type
	Gui, DDL: New, % "-Caption -DPIScale +LastFound +ToolWindow +AlwaysOnTop HWNDhwnd_ddl" (vars.linux ? "" : " +E0x02000000 +E0x00080000"), Exile UI: Drop-Down List
	Gui, DDL: Color, Purple
	WinSet, TransColor, Purple
	Gui, DDL: Font, % "s" object.fSize " cWhite", % vars.system.font
	Gui, DDL: Margin, % (margin := (object.type = "minimap" ? settings.lootfilter.fWidth//2 : 0)), % margin

	If !object.list.Count()
		Return
	Else If (object.list.Count() = 1)
		object.list.InsertAt(1, "")

	LLK_PanelDimensions(object.list, object.fSize, wList, hList), controls := {}, HWNDs := [], wList := Max(wList, coord_array.3), hList := Max(hList, coord_array.4)
	If vars.linux
		Gui, DDL: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel([1, wList, object.list.Count() * hList - 1], settings.general.slop, settings.general.radius,, settings.general.cButtons)
	For index, val in object.list
	{
		If (type = "minimap")
		{
			If !vars.pics.lootfilter[val]
				vars.pics.lootfilter[val] := LLK_ImageCache("img\GUI\lootfilter\" val ".png",, settings.lootfilter.fHeight2 - 2)
			Gui, DDL: Add, Pic, % (A_Index = 1 ? "Section" : "ys") " HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.lootfilter[val]
		}
		Else Gui, DDL: Add, Text, % "Section" (A_Index != 1 ? " xs" : " x0 y-1") " w" wList " h" hList " 0x200 HWNDhwnd BackgroundTrans" (val = object.current ? " cLime" : "") . (align ? " " align : ""), % (!align ? " " : "") . val . (align = "right" ? " " : "")
		controls[hwnd] := val, HWNDs.Push(hwnd)
	}

	Gui, DDL: Show, % "NA x10000 y10000 AutoSize"
	If !vars.linux
		Gui, DDL: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel(hwnd_ddl, settings.general.slop, settings.general.radius,, settings.general.cButtons)
	WinSet, Redraw,, % "ahk_id " hwnd_ddl
	Sleep 50
	WinGetPos, x, y, w, h, % "ahk_id " hwnd_ddl

	xPos := (type = "minimap" ? coord_array.1 + coord_array.3//2 - w//2 : coord_array.1), yPos := coord_array.2, Gui_CheckBounds(xPos, yPos, w, h)
	Gui, DDL: Show, % "x" xPos " y" yPos
	WinWaitActive, ahk_id %hwnd_ddl%

	If (safe := vars.general.safe_mode)
	{
		MouseGetPos, xPos, yPos, win_hover, control_hover, 2
		wMouse := Blank(win_hover) ? 0 : win_hover, cMouse := Blank(control_hover) ? 0 : control_hover
	}
	While Blank(input) && ((safe ? wMouse : vars.general.wMouse) = hwnd_ddl) && WinActive("ahk_id " hwnd_ddl)
	{
		If safe
		{
			MouseGetPos, xPos, yPos, win_hover, control_hover, 2
			wMouse := Blank(win_hover) ? 0 : win_hover, cMouse := Blank(control_hover) ? 0 : control_hover
		}
		KeyWait, LButton, D T0.25
		If (safe ? cMouse : vars.general.cMouse) && !ErrorLevel
			input := controls[safe ? cMouse : vars.general.cMouse]
	}
	If !Blank(input) && (object.cHWND)
	{
		GuiControl, Text, % object.cHWND, % (!prev_align ? " " : "") . input . (prev_align = "right" ? " " : "")
		GuiControl, movedraw, % object.cHWND
	}
	If altsubmit
		input := [input, LLK_HasVal(HWNDs, (safe ? cMouse : vars.general.cMouse))]
	KeyWait, LButton
	Gui, DDL: Destroy
	Return input
}

Gui_Dummy(hwnd) ;used for A_Gui checks: "If (A_Gui = hwnd)" doesn't work reliably if the hwnd is blank, so this function returns -1 instead
{
	local

	If Blank(hwnd)
		Return -1
	Else Return hwnd
}

Gui_HelpToolTip(HWND_key)
{
	local
	global vars, settings
	static toggle := 0

	If vars.general.drag
		Return

	WinGetPos, xControl, y, wControl, h, % "ahk_id " vars.hwnd.help_tooltips[HWND_key]
	If Blank(y) || Blank(h)
	{
		MouseGetPos, x, y
		h := settings.general.fHeight
	}
	HWND_key := StrReplace(HWND_key, "|"), check := SubStr(HWND_key, 1, InStr(HWND_key, "_") - 1), control := SubStr(HWND_key, InStr(HWND_key, "_") + 1)
	If (check = "donation")
		check := "settings", donation := 1
	HWND_checks := {"cheatsheet": 0, "cheatsheets": "cheatsheet_menu", "maptracker": "maptracker_logs", "maptrackernotes": "maptrackernotes_edit", "notepad": 0, "leveltracker": "leveltracker_screencap", "leveltrackereditor": "leveltracker_editor", "leveltrackerschematics": "skilltree_schematics", "actdecoder": 0, "lootfilter": 0, "snip": 0, "lab": 0, "searchstrings": "searchstrings_menu", "statlas": 0, "updater": "update_notification", "geartracker": 0, "seed-explorer": "legion", "radial": 0, "recombination": 0, "sanctum": 0, "sanctumrelics": "sanctum_relics", "anoints": 0, "exchange": 0, "alarm": 0, "leveltrackergems": "leveltracker_gempickups", "leveltrackergemcutting": "leveltracker_gemcutting", "async": 0, "asynclogs": "async_logs"}

	If (check = "alarm") && InStr(HWND_key, "set ")
		WinGetPos, xWin, yWin, wWin, hWin, % "ahk_id " vars.hwnd.alarm.alarm_set.main
	Else If (check != "settings")
		WinGetPos, xWin, yWin, wWin, hWin, % "ahk_id " vars.hwnd[(HWND_checks[check] = 0) ? check : HWND_checks[check]][(check = "leveltrackerschematics") ? "info" : "main"]

	For index, val in ["xWin", "yWin", "wWin", "hWin"]
		If !IsNumber(%val%)
			%val% := 0

	If (check = "lab" && InStr(control, "square"))
		vars.help.lab[control] := [vars.lab.compass.rooms[StrReplace(control, "square")].name], vars.help.lab[control].1 .= (vars.help.lab[control].1 = vars.lab.room.2) ? " (" Lang_Trans("lab_movemarker") ")" : ""

	If (check = "lootfilter") && RegexMatch(control, "i)^dummy|tier\s")
		lootfilter := settings.lootfilter.profile, database := (!IsObject(vars.help.lootfilter.rollback) ? vars.help2 : vars.help)
	Else database := (donation ? vars.settings.donations : (!IsObject(vars.help[check][control]) ? vars.help2 : vars.help))

	tooltip_width := (check = "settings") ? 34*settings.general.fWidth : wWin * (check = "cheatsheets" && vars.cheatsheet_menu.type = "advanced" ? 0.5 : InStr("leveltrackereditor, sanctum", check) ? 0.75 : 1)
	tooltip_width := (check = "actdecoder") ? 600 * Max(settings.actdecoder.sLayouts, 1) : (RegExMatch(check, "i)anoints|gemcutting") ? settings.general.fWidth * 50 : tooltip_width)
	tooltip_width := (check = "cheatsheet" ? settings.general.fWidth * 40 : tooltip_width)

	If (check = "exchange")
		tooltip_width := vars.exchange.wTooltip, xWin := xWin + wWin/2 - tooltip_width/2 - 1, yWin := y + h * (InStr(control, "edit field") ? 3 : 1)
	Else If (check = "alarm" || check = "leveltrackerschematics")
		tooltip_width := vars.monitor.h * 0.4, xWin := xWin + wWin/2 - tooltip_width/2
	Else If (check = "radial")
		tooltip_width := wWin * 2
	Else If (check = "lootfilter")
		tooltip_width := wWin/2
	Else If (check = "leveltrackergems")
		tooltip_width := settings.general.fWidth * 25

	If !tooltip_width
		Return

	toggle := !toggle, GUI_name := "help_tooltip" toggle, fHeight := settings.general.fHeight
	Gui, %GUI_name%: New, % "-Caption -DPIScale +LastFound +AlwaysOnTop +ToolWindow +E0x20 HWNDtooltip " (vars.linux ? "+Border" : "+E0x02000000 +E0x00080000")
	Gui, %GUI_name%: Color, Black
	WinSet, TransColor, Purple
	Gui, %GUI_name%: Margin, % fHeight//2, % fHeight//3
	Gui, %GUI_name%: Font, % "s" settings.general.fSize - 2 " cWhite", % vars.system.font
	hwnd_old := vars.hwnd.help_tooltips.main, vars.hwnd.help_tooltips.main := tooltip, vars.general.active_tooltip := vars.general.cMouse

	target_array := (donation ? database[control].2.Clone() : database[check][control].Clone())

	If (control = "leveltracker profile select")
	{
		profile := LLK_HasVal(vars.hwnd.settings, vars.general.cMouse), profile := SubStr(profile, 8, 1)
		profile := (IsNumber(profile) ? profile : ""), ini := IniBatchRead("ini" vars.poe_version "\leveling guide" profile ".ini", "info")
		If (name := ini.info.name) || (character := ini.info.character)
			target_array.InsertAt(1, Trim(ini.info.character ":`n" name, "`n:") "(/underline)(/bold)")
	}
	Else If (control = "iteminfo profiles")
	{
		profile := LLK_HasVal(vars.hwnd.help_tooltips, vars.general.cMouse), profile := SubStr(profile, InStr(profile, "|")), profile := (InStr(profile, "|") ? StrLen(profile) : 0)
		If !Blank(profile_name := settings.iteminfo["profile_name" profile])
			target_array.InsertAt(1, Lang_Trans("global_name") " " profile_name "(/bold)(/underline)")
	}

	If InStr(control, "updater changelog")
		For index0, val in vars.updater.changelog
		{
			If !InStr(control, val.1.1)
				Continue
			For index, text in val
				If (index > 1)
				{
					If (index != 2)
						Gui, %GUI_name%: Add, Text, % "xs w" tooltip_width " h2 Border BackgroundTrans"
					Gui, %GUI_name%: Add, Text, % "Section " (index = 2 ? "x" fHeight//2 " y" fHeight//3 : "xs") " w" tooltip_width (InStr(text, "(/highlight)") ? " cFFFF00" : "") " BackgroundTrans", % StrReplace(StrReplace(text, "&", "&&"), "(/highlight)")
				}
		}
	Else If lootfilter
	{
		Loop, Parse, control
			If IsNumber(A_LoopField) || (A_LoopField = "-")
				index_mod .= A_LoopField

		If InStr(control, "tier ")
			text := [[(StrLen(SubStr(control, 6)) = 1 ? SubStr(control, 6) "-tier" : SubStr(control, 6))], [Lang_Trans("lootfilter_tierbrowse")]], alignment := " Center"
		Else
		{
			If (index_mod = 0)
				text := [[Lang_Trans("lootfilter_fullrollback")]]
			Else
			{
				mod := (!InStr(control, "pending") ? vars.lootfilter.modifications["profile" lootfilter][index_mod] : vars.lootfilter.modifications_pending[index_mod])
				If !IsObject(mod) || (index_mod < 0) && vars.lootfilter.modifications_pending[index_mod]
					mod := vars.lootfilter.modifications_pending[index_mod]
				If mod.type
					text := [[LLK_StringCase(Lang_Trans("global_type") " " mod.type (mod.tier ? "`n" Lang_Trans("global_tier") . Lang_Trans("global_colon") . (mod.source.tier ? " " mod.source.tier " –>" : "") " " mod.tier : ""))]]
				Else text := []
			}
			For key, val in mod.modifications
				If !IsNumber(key)
					key := LLK_StringCase(key), val := LLK_StringCase(val), text.Push([LLK_StringCase(key ": " (IsObject(val) ? (string := LLK_ArrayDump(val, " ", "x")) : val)), (InStr(key, "color") ? RGB_Convert(string) : "")])
			If mod.warning
				text.Push(["warning: " mod.warning, "FF8000"])
			For index, array in text
				If InStr(array.1, "playalertsound")
				{
					parse := SubStr(array.1, InStr(array.1, ":") + 2), parse := StrSplit(parse, " ")
					If (parse.Count() = 1 || parse.Count() = 2) && IsNumber(parse.1)
						text[index].1 := StrReplace(text[index].1, parse.1, LLK_HasVal(settings.lootfilter.sound_tags, parse.1),, 1)
				}
				Else If InStr(array.1, "minimapicon")
				{
					parse := SubStr(array.1, InStr(array.1, ":") + 2), parse := StrSplit(parse, " "), sizes := ["medium", "small"], sizes.0 := "large"
					If IsNumber(parse.1)
						text[index].1 := StrReplace(text[index].1, parse.1, Lang_Trans("global_" sizes[parse.1]),, 1)
				}

			If (index_mod >= 0)
				For index, val in database.lootfilter.rollback
					If !(index_mod = 0 && index = 1)
						text.Push([val])

			If InStr(control, "pending")
				text.InsertAt(1, [Lang_Trans("lootfilter_pending"), "Yellow"])
			If RegExMatch(mod.action, "i)global\s|economy")
			{
				text.InsertAt(1, [Lang_Trans("lootfilter_globalsetting") . (InStr(mod.action, "economy") ? Lang_Trans("global_colon") " " Lang_Trans("lootfilter_economy") : ""), "Aqua"])
				For index, val in database.lootfilter["global setting info"]
					If !(index_mod = 0 && index = 1)
						text.Push([val])
			}
			If RegExMatch(mod.action, "i)global\s|economy") && IsObject(vars.lootfilter.modifications_pending[index_mod])
				text.InsertAt(1, [Lang_Trans("lootfilter_pending"), "Yellow"])
		}
		For index, val in text
		{
			If (index != 1)
				Gui, %GUI_name%: Add, Text, % "xs w" tooltip_width " h2 Border BackgroundTrans"
			Gui, %GUI_name%: Add, Text, % "Section " (index = 1 ? "x" fHeight//2 " y" fHeight//3 : "xs") " w" tooltip_width . (val.2 ? " c" val.2 : "") . alignment " BackgroundTrans", % val.1
		}
	}
	Else For index, text in target_array
	{
		If IsObject(text)
			text := (vars.poe_version ? text.2 : text.1)
		If !text
			Continue
		font := InStr(text, "(/bold)") ? "bold" : "", font .= InStr(text, "(/underline)") ? (font ? " " : "") "underline" : "", font := !font ? "norm" : font, text := StrReplace(text, "&", "&&")
		color := (InStr(text, "(/highlight)") ? "FFFF00" : "White")
		For index0, remove in ["underline", "bold", "highlight"]
			text := StrReplace(text, "(/" remove ")")
		Gui, %GUI_name%: Font, % font
		settings_selection := (check = "settings" && RegexMatch(control, "i)^selection\s") ? 1 : 0)
		If (A_Index != 1)
			Gui, %GUI_name%: Add, Text, % "xs w" tooltip_width - 2*(fHeight//2) " h2 Border BackgroundTrans"
		Gui, %GUI_name%: Add, Text, % "Section " (A_Index = 1 ? "x" fHeight//2 " y" fHeight//3 : "xs") . (InStr(control, "recentchanges") ? "" : " Center ") . (settings_selection ? "" : " w" tooltip_width - 2*(fHeight//2)) . (vars.lab.room.2 && InStr(text, vars.lab.room.2) ? " cLime" : " c" color) " BackgroundTrans", % LLK_StringCase(text)
	}

	Gui, %GUI_name%: Show, NA AutoSize x10000 y10000

	If !vars.linux
		Gui, %GUI_name%: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel(tooltip, settings.general.slop, settings.general.radius)
	WinSet, Redraw,, % "ahk_id " tooltip
	Sleep 50

	WinGetPos,,, width, height, ahk_id %tooltip%
	xPos := (check = "settings") ? vars.settings.x + vars.settings.wSelection - 1 : xWin + (check = "leveltrackereditor" ? (wWin - 2)//8 : 0)
	yPos := InStr(control, "updater changelog") && (height > vars.monitor.h - (y + h)) ? y - height - 1 : (y + h + height + 1 > vars.monitor.y + vars.monitor.h) ? y - height : y + h

	If (check = "lootfilter")
		xPos := xWin - width, yPos := y
	Else If (check = "leveltrackergems")
		xPos := xControl, yPos := y + h
	Else If (check = "statlas")
		yPos := yWin + hWin
	Else If (check = "exchange")
		yPos := yWin
	Else If (check = "alarm")
		yPos := yWin - height + 1
	Else If (check = "leveltrackerschematics")
		xPos := vars.client.x + vars.client.w/2 - tooltip_width/2
	Else If (check = "leveltrackergemcutting")
		xPos := (control = "general" ? xControl : xControl + wControl), yPos := (control = "general" ? y + h : y)
	Else If (check = "radial")
		xPos := xWin + wWin/2 - tooltip_width/2
	Else If (check = "actdecoder")
		xPos := (vars.general.xMouse + tooltip_width >= vars.monitor.x + vars.monitor.w ? vars.monitor.x + vars.monitor.w - tooltip_width : vars.general.xMouse)
	Else If settings_selection
		xPos := xControl, yPos := y + h - 1
	Else If (check = "settings")
		xPos := (vars.settings.x + vars.settings.w + width >= vars.monitor.x + vars.monitor.w ? vars.settings.x - width : vars.settings.x + vars.settings.w)
		, yPos := (RegexMatch(control, "i)updater.changelog|recentchanges") ? vars.settings.y : Max(vars.settings.y, y + h//2 - height//2))

	If (check = "alarm" && yPos < vars.monitor.y)
		yPos := yWin + hWin - 1

	If !RegexMatch(check, "i)leveltrackereditor|leveltrackergems")
		Gui_CheckBounds(xPos, yPos, width, height)
	Gui, %GUI_name%: Show, % "NA x"xPos " y"(InStr("notepad, lab, leveltracker, snip, searchstrings, maptracker", check) ? yWin - (InStr("maptracker", check) ? height - 1 : 0) : yPos)
	LLK_Overlay(tooltip, (width < 10) ? "hide" : "show",, GUI_name), LLK_Overlay(hwnd_old, "destroy")
}

Gui_HWND(name)
{
	local
	global vars

	For index, object in vars.GUI
		If (object.name = name)
			Return object.hwnd
}

Gui_Label(GUI_name, options, text := " ", tooltip := "", global_hwnd := "", corners := "[]", radius := "", border := "[]", color := "", enabled := "")
{
	local
	global vars, settings

	cButtons := settings.general.cButtons, cButtons2 := settings.general.cButtons2
	If !border
		no_border := 1

	If (corners = 1)
		corners := [1, 1, 1, 1]

	If IsObject(global_hwnd)
		hwnd_back := global_hwnd.2, hwnd_toggle := global_hwnd.3, global_hwnd := global_hwnd.1

	If Blank(color)
		color := (settings.general.fill ? settings.general.cButtons2 : 0)

	If IsObject(enabled)
		tColor := enabled.2, enabled := enabled.1

	Loop, % (vars.linux ? 2 : 1)
	{
		hwnd_bottom := hwnd_text
		Gui, %GUI_name%: Add, Text, % options " BackgroundTrans HWNDhwnd_text" (Blank(enabled) ? "" : " c" (enabled ? vars.settings.cEnabled : (Blank(tColor) ? settings.general.cDisabled : tColor))), % text

		If (no_border && !color)
			Break
		Else
			If (A_Index = 2)
				GuiControl, % "+Hidden", % hwnd_bottom
			Else
			{
				If vars.linux && hwnd_toggle
					Gui, %GUI_name%: Add, Pic, % "xp yp HWNDhwnd_toggle", % "HBitmap:" Gui_BackgroundPanel(hwnd_text, corners, radius,, color)
				Gui, %GUI_name%: Add, Pic, % (RegExMatch(options, "i)(^|\s)hidden($|\s)") ? "Hidden " : "") "xp yp BackgroundTrans HWNDhwnd_pic", % "HBitmap:" Gui_BackgroundPanel(hwnd_text, (IsObject(corners) ? corners : 0), radius, border, color)
				If !vars.linux && hwnd_toggle
					Gui, %GUI_name%: Add, Pic, % "xp yp HWNDhwnd_toggle", % "HBitmap:" Gui_BackgroundPanel([hwnd_pic], corners, radius,, color)
			}

		Loop, Parse, options, % " "
		{
			If (A_Index = 1)
				options := "xp yp wp hp"
			options .= (RegExMatch(A_LoopField, "i)^(x|y|w(p|.*\d)|h(p|.*\d))") ? "" : " " A_LoopField)
		}
	}	

	If tooltip
		vars.hwnd.help_tooltips[tooltip] := hwnd_text

	object := vars
	For index, val in (split := StrSplit(global_hwnd, ".", " `t`n`r"))
	{
		If (index = split.Count())
		{
			object[val] := hwnd_text
			If hwnd_back
				object[val . hwnd_back] := hwnd_pic
		}
		Else If !IsObject(object[val])
			object[val] := {}
		object := object[val]
	}
	Return {"text": hwnd_text, "back": hwnd_pic, "toggle": hwnd_toggle}
}

Gui_MenuWidget(cHWND := "", mode := "", hotkey := 1)
{
	local
	global vars, settings

	If !IsObject(mode)
	{
		selection := {5: "settings"}, added := 1
		For index, feature in ["leveltracker", "maptracker", "notepad", "lootfilter", "anoints"]
			If !settings.general.dev && (feature = "anoints" && !vars.client.stream)
				Continue
			Else If settings.features[feature] || settings.qol[feature]
				selection[vars.radial.order[added]] := feature, added += 1

		vars.radial.active := "menu", Gui_RadialMenu(selection)
		If !Blank(settings.hotkeys.menuwidget)
		{
			KeyWait, % settings.hotkeys.menuwidget
			KeyWait, % Hotkeys_Convert(settings.hotkeys.menuwidget)
		}
		Return
	}

	longpress := mode.longpress
	Switch mode.check
	{
		Default:
			LLK_ToolTip("no action")

		Case "anoints":
			If !longpress
				Anoints()
			Else Switch Gui_RadialMenu({2: "settings", 5: "anoints"}, "LButton")
			{
				Case "anoints":
					Anoints()
				Case "settings":
					Settings_menu("anoints")
			}

		Case "leveltracker":
			If !longpress
			{
				If (hotkey = 1)
					Leveltracker(cHWND, hotkey)
				Else If (hotkey = 2) && settings.leveltracker.geartracker
					Geartracker("toggle")
			}
			Else Switch Gui_RadialMenu({2: "settings", 4: "close", 5: "leveltracker", 6: (settings.leveltracker.geartracker ? "geartracker" : "")}, "LButton")
			{
				Case "close":
					Leveltracker_Toggle("destroy"), vars.hwnd.leveltracker := ""
				Case "geartracker":
					Geartracker("toggle")
				Case "leveltracker":
					Leveltracker(vars.general.cMouse, 1)
				Case "settings":
					Settings_menu("leveling tracker")
			}

		Case "lootfilter":
			If !longpress
				Lootfilter_Editor(Blank(vars.lootfilter.search[vars.lootfilter.search.0]) ? "" : "home")
			Else Switch Gui_RadialMenu({2: "settings", 5: "lootfilter"}, "LButton")
			{
				Case "settings":
					Settings_menu("filterspoon")
				Case "lootfilter":
					Lootfilter_Editor()
			}

		Case "maptracker":
			If !longpress
				Maptracker("", hotkey)
			Else Switch Gui_RadialMenu({2: "settings", 5: "maptracker", 6: (vars.maptracker.pause ? "resume" : "pause")}, "LButton")
			{
				Case "pause":
					Maptracker("", 2)
				Case "resume":
					Maptracker("", 2)
				Case "settings":
					Settings_menu("mapping tracker")
				Case "maptracker":
					Maptracker("", 1)
			}

		Case "notepad":
			If !longpress
				Notepad(hotkey = 1 ? "open" : "quick")
			Else Switch Gui_RadialMenu({2: "settings", 4: "close", 5: "notepad", 6: "quick-note"}, "LButton")
			{
				Case "close":
					For key, hwnd in vars.hwnd.notepad_widgets
						LLK_Overlay(hwnd, "destroy")
					vars.hwnd.notepad_widgets := {}, vars.notepad_widgets := {}
				Case "notepad":
					Notepad("open")
				Case "quick-note":
					Notepad("quick")
				Case "settings":
					Settings_menu("minor qol tools")
			}

		Case "settings":
			If !longpress
			{
				If WinExist("ahk_id "vars.hwnd.settings.main)
					Settings_menuClose()
				Else Settings_menu()
			}
			Else Switch Gui_RadialMenu({2: "restart", 5: "settings", 8: "close"}, "LButton")
			{
				Case "close":
					ExitApp
				Case "restart":
					LLK_Restart()
				Case "settings":
					Settings_menu()
			}
	}
}

Gui_MsgBox(usecase, title := "exile ui", text := "[]", coords := "[]", choices := "[]", align := "Left")
{
	local
	global vars, settings

	If !IsObject(vars.settings)
		Settings_menu("init")
	If (coords = "nodrag")
		nodrag := 1, coords := ""

	If (check := LLK_HasVal(vars.MsgBox, usecase,,,, 1))
	{
		control := LLK_HasVal(vars.MsgBox[check].hwnd, usecase), usecase := check
		If (control = "title")
		{
			WinGetPos, xWin, yWin, width, height, % "ahk_id " vars.MsgBox[usecase].hwnd.main
			MouseGetPos, xMouse, yMouse
			While GetKeyState("LButton", "P")
			{
				LLK_Drag(width, height, x, y, 1, vars.MsgBox[check].name,, xMouse - xWin, yMouse - yWin)
				Sleep 15
			}
			vars.general.drag := 0
			Return
		}
		Else KeyWait, LButton

		vars.MsgBox[usecase].choice := control
		LLK_Overlay(vars.MsgBox[usecase].hwnd.main, "destroy")
		Return
	}

	If !IsObject(text)
		text := [text]
	If !IsObject(vars.MsgBox)
		vars.MsgBox := {}

	GUI := "MsgBox_" LLK_StringReplace(usecase, [[" ", "_"], ["-", "_"]]), fHeight := settings.general.fHeight
	Gui, %GUI%: New, % "-DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow HWNDhwnd_msgbox " (vars.linux ? "+Border" : "+E0x02000000 +E0x00080000")
	Gui, %GUI%: Color, Black
	WinSet, TransColor, Purple
	Gui, %GUI%: Margin, % fHeight//2, % fHeight//3
	Gui, %GUI%: Font, % "Bold s" settings.general.fSize " cWhite", % vars.system.font
	vars.MsgBox[usecase] := {"hwnd": {"main": hwnd_msgbox}, "name": GUI}, dimensions := [], wUnits := 48

	If RegExMatch(title, "i)^\(color:.*\)")
		color := SubStr(title, InStr(title, ":") + 1), color := SubStr(color, 1, InStr(color, ")") - 1), title := SubStr(title, InStr(title, ")") + 1)
	Gui, %GUI%: Add, Text, % "Section x" fHeight//2 " y" fHeight//3 " w" wUnits*settings.general.fWidth " Center BackgroundTrans HWNDhwnd" (nodrag ? "" : " gGui_MsgBox") . (color ? " c" color : ""), % LLK_StringCase(title)
	vars.MsgBox[usecase].hwnd.title := hwnd
	Gui, %GUI%: Font, norm

	For index, val in text
	{
		If RegExMatch(val, "\(color:.*\)")
			color := SubStr(val, InStr(val, "(color:") + 7), color := SubStr(color, 1, InStr(color, ")") - 1), val := StrReplace(val, "(color:" color ")"), color .= " "
		Else color := "White "
		Gui, %GUI%: Add, Text, % "Section xs y+" (index = 1 ? settings.general.fHeight : Round(0.4*settings.general.fHeight)) " w" wUnits*settings.general.fWidth " BackgroundTrans c" color . align, % (nodrag ? val : LLK_StringCase(val))
	}

	If !choices.Count()
		choices := ["ok"]
	For index, val in choices
		check := Lang_Trans("global_" val), dimensions.Push(check ? check : val)
	LLK_PanelDimensions(dimensions, settings.general.fSize, wButtons, hButtons)

	For index, val in choices
		Gui_Label(GUI, (index = 1 ? "Section xs x" fHeight//2 + (wUnits/2)*settings.general.fWidth - (choices.Count() = 1 ? wButtons/2 : wButtons + settings.general.fWidth//2) " y+" settings.general.fHeight//2 : "ys x+" settings.general.fWidth) " w" wButtons " Center gGUI_MsgBox", ((check := Lang_Trans("global_" val)) ? check : val),, "MsgBox." usecase ".hwnd." val, settings.general.slop, settings.general.radius,, settings.general.cButtons)

	Gui, %GUI%: Add, Text, % "xs y+1 w10 h" settings.general.fHeight//2 " BackgroundTrans"
	Gui, %GUI%: Show, % "NA x10000 y10000 AutoSize"
	If !vars.linux
		Gui, %GUI%: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel(hwnd_msgbox, settings.general.slop, 2*settings.general.radius)
	WinSet, Redraw,, % "ahk_id " hwnd_msgbox
	Sleep 50
	WinGetPos,,, Width, Height, ahk_id %hwnd_msgbox%

	xPos := (Blank(coords.1) ? vars.monitor.x + vars.monitor.w//2 - width/2 : coords.1), yPos := (Blank(coords.2) ? vars.monitor.y + vars.monitor.h//2 - height/2 : coords.2)
	Gui, %GUI%: Show, % "x" (Blank(xPos) ? "Center" : xPos) " y" (Blank(yPos) ? "Center" : yPos) 
	LLK_Overlay(hwnd_msgbox, "show", 0, GUI)

	While Blank(vars.MsgBox[usecase].choice)
		Sleep 200
	Return RegexMatch(vars.MsgBox[usecase].choice, "i)yes|ok")
}

Gui_Name(GuiHWND)
{
	local
	global vars

	For index, val in vars.GUI
		If !Blank(LLK_HasVal(val, GuiHWND))
			Return val.name
}

Gui_RadialMenu(selection := "", longpress := 0)
{
	local
	global vars, settings
	static toggle := 0

	active := (vars.radial.active = "menu" ? "menu" : "macros"), height := 4 * settings[(active = "menu" ? "general" : "macros")].wMenu, toggle := !toggle, GUI := "radial_menu" toggle
	vars.radial.click_select := (longpress ? vars.radial.click_select : ""), vars.radial.wait := 1, animations := settings.general.animations, slop := settings.general.slop, height := height + Ceil(height/3)
	While Mod(height, 2)
		height += 1

	Gui, %GUI%: New, % "-DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow HWNDradial_menu" (vars.linux ? "" : " +E0x02000000 +E0x00080000")
	Gui, %GUI%: Color, Purple
	WinSet, TransColor, % "Purple" (animations.enable && !longpress ? " " animations.trans : "")
	Gui, %GUI%: Margin, % (margin := Round(height/10)), % margin
	Gui, %GUI%: Font, % "s" settings[(active = "menu" ? "general" : "macros")].sMenu " cWhite", % vars.system.font
	hwnd_old := vars.hwnd.radial.main, vars.hwnd.radial := {"main": radial_menu, "indexed": {}}, positions := [], poe2 := {"anoints": 1, "lootfilter": 1}

	Loop 9
	{
		index := A_Index, val := selection[index]
		If val && !IsNumber(val)
		{
			click := vars.radial.click_select
			img := (val = "close" && click = "notepad" ? "notepad_close" : (val = "close" && click = "leveltracker" ? "leveltracker_close" : val))
			file := (val = "leveltracker" && !(vars.hwnd.leveltracker.main || vars.leveltracker.toggle)) ? "0" : (poe2[val] ? vars.poe_version : "")
			file := (val = "maptracker" && vars.maptracker.pause) ? 0 : file
			If !vars.pics.radial[active][img . file]
				vars.pics.radial[active][img . file] := Gui_BackgroundPanel([1, height, height], slop,,,, "img\GUI\radial menu\" img . file ".png")
			If RegExMatch(val, "i)(settings|leveltracker|maptracker)$")
				If !vars.pics.radial[active][img . (file = "0" ? "" : "0")]
					vars.pics.radial[active][img . (file = "0" ? "" : "0")] := Gui_BackgroundPanel([1, height, height], slop,, (val = "settings" ? "push 00FF00" : ""),, "img\GUI\radial menu\" img . (file = "0" || val = "settings" ? "" : "0") ".png")
		}

		style := (InStr("147", index) ? "Section" : "") . (InStr("47", index) ? " xs" : (index = 1 ? "" : " ys"))
		If !val
			Gui, %GUI%: Add, Progress, % style " w" height " h" height " Disabled BackgroundTrans Hidden HWNDhwnd"
		Else If (val != "settings" && vars.radial.active = "custommacros")
		{
			If !vars.pics.radial[active].square_black
				vars.pics.radial[active].square_black := Gui_BackgroundPanel([1, height, height], slop)
			Loop, % (vars.linux ? 2 : 1)
			{
				Gui, %GUI%: Add, Text, % (A_Index = 1 ? (vars.linux ? "Hidden " : "") . style " w" height " h" height : "xp yp wp hp") " Center 0x200 BackgroundTrans HWNDhwnd0", % settings.macros["label_" val]
				If (A_Index = 2)
					Break
				Gui, %GUI%: Add, Pic, % "xp yp HWNDhwnd", % "HBitmap:*" vars.pics.radial[active].square_black
			}
		}
		Else Gui, %GUI%: Add, Pic, % style " BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.radial[active][img . file]

		If (!longpress || vars.radial.click_select = "settings") && (active = "menu" && val = "settings")
		{
			Gui, %GUI%: Add, Pic, % (vars.linux ? "Hidden " : "") "xp yp wp hp BackgroundTrans HWNDhwnd_back", % "HBitmap:*" vars.pics.radial[active][img . file "0"]
			vars.hwnd.radial["settings0"] := hwnd_back
		}

		If val
		{
			vars.hwnd.radial[val] := vars.hwnd.radial.indexed[index] := (vars.linux && vars.radial.active = "custommacros" && val != "settings" ? hwnd0 : hwnd)
			If (vars.radial.active = "custommacros")
				vars.hwnd.radial.indexed[index "_text"] := hwnd0
			entry := (!Blank(check0 := vars.radial.click_select) ? check0 " " val : val)

			If check0 && (check0 != "settings") && (val = "settings")
				vars.hwnd.help_tooltips["radial_settings sub-menu" handle] := hwnd, handle .= "|"
			Else If vars.help.radial[entry].Count() || vars.help2.radial[entry].Count()
				vars.hwnd.help_tooltips["radial_" entry] := hwnd
		}
		Else vars.hwnd.radial.indexed[index] := hwnd
		ControlGetPos, xPos, yPos,,,, ahk_id %hwnd%
		positions[index] := [xPos, yPos]
	}

	If !vars.linux && longpress && animations.enable
		Loop 9
		{
			ControlMove,, % positions[5].1 + (positions[A_Index].1 - positions.5.1) / 2, positions.5.2 + (positions[A_Index].2 - positions.5.2) / 2,,, % "ahk_id " vars.hwnd.radial.indexed[A_Index]
			If (vars.radial.active = "custommacros")
				GuiControl, +Hidden, % vars.hwnd.radial.indexed[A_Index "_text"]
		}

	If !longpress
		xPos := vars.general.xMouse - 2 * margin - 1.5 * height, yPos := vars.general.yMouse - 2 * margin - 1.5 * height
	Else xPos := vars.radial.selection.x - 2 * margin - height, yPos := vars.radial.selection.y - 2 * margin - height

	Gui_CheckBounds(xPos, yPos, 4 * margin + 3 * height, 4 * margin + 3 * height)
	Gui, %GUI%: Show, % "NA x" xPos " y" yPos
	LLK_Overlay(radial_menu, "show",, GUI), LLK_Overlay(hwnd_old, "destroy")
	WinGetPos, xWin, yWin, wWin, hWin, % "ahk_id " radial_menu
	vars.radial.window := {"x1": xWin, "y1": yWin, "x2": xWin + wWin, "y2": yWin + hWin}

	If !longpress && animations.enable
		Gui_Animate("open", radial_menu)

	SetControlDelay, 0
	If !vars.linux && longpress && animations.enable
	{
		Loop, % (count := positions.5.1 - positions.4.1)
		{
			outer := A_Index
			If (A_Index < count * 0.75) || Mod(A_Index, 3)
				Continue
			Loop, % 9
				If (A_Index != 5) && vars.hwnd.radial.indexed[A_Index]
				{
					xPos := positions.5.1 + (InStr("147", A_Index) ? -outer : (InStr("369", A_Index) ? outer : 0))
					yPos := positions.5.2 + (InStr("123", A_Index) ? -outer : (InStr("789", A_Index) ? outer : 0))
					ControlMove,, % xPos, % yPos,,, % "ahk_id " vars.hwnd.radial.indexed[A_Index]
				}
			Sleep, 15
		}
		If (vars.radial.active = "custommacros")
			Loop 9
				GuiControl, -Hidden, % vars.hwnd.radial.indexed[A_Index "_text"]
	}
	vars.radial.wait := 0

	If longpress
	{
		KeyWait, % longpress
		val := LLK_HasVal(vars.hwnd.radial, vars.general.cMouse), val := StrReplace(val, "settings0", "settings"), LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
		Return val
	}
	Else vars.radial.hover_select := ""

	If settings.hotkeys.menuwidget
		KeyWait, % settings.hotkeys.menuwidget
}

Gui_RadialMenu2(cHWND := "", hotkey := 1)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.radial, cHWND), check := StrReplace(check, "settings0", "settings"), control := SubStr(check, InStr(check, "_") + 1)
	KeyWait, LButton, T0.25
	If ErrorLevel
	{
		WinGetPos, xSelection, ySelection, wSelection, hSelection, % "ahk_id " cHWND
		longpress := 1, vars.radial.click_select := check, vars.radial.selection := {"x": xSelection, "y": ySelection}
	}

	If !longpress
		LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""

	If !Blank(check)
		If (vars.radial.active = "menu")
			Gui_MenuWidget(cHWND, {"longpress": longpress, "check": check}, hotkey)
		Else If (vars.radial.active = "fasttravel")
			Macro_FastTravel(cHWND, {"longpress": longpress, "check": check}, hotkey)
		Else Macro_CustomMacros(cHWND, {"longpress": longpress, "check": check}, hotkey)

	If longpress
		LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
}

Gui_Slider(hwnd_label, array_mincurrentmax, interval, format := "", increment := 1)
{
	local
	global vars, settings

	If hwnd_label && Blank(LLK_ControlGetPos(hwnd_label).x) || Blank(array_mincurrentmax.1) || Blank(array_mincurrentmax.2) || Blank(array_mincurrentmax.3) || !interval
	{
		LLK_ToolTip((settings.general.dev ? "invalid params" : Lang_Trans("global_error")),,,,, "Red")
		KeyWait, LButton
		Return
	}

	MouseGetPos, x, y
	min := array_mincurrentmax.1, current := array_mincurrentmax.2, max := array_mincurrentmax.3
	While GetKeyState("LButton", "P")
	{
		MouseGetPos, x1, y1
		If (Abs(x1 - x) >= Abs(y1 - y))
			val := (x1 >= x ? Min(current + increment * ((x1 - x)//interval), max) : Max(current - increment * ((x - x1)//interval), min))
		Else val := (y1 <= y ? Min(current + increment * ((y - y1)//interval), max) : Max(current - increment * ((y1 - y)//interval), min))

		If (val != prev_val)
		{
			GuiControl, Text, % hwnd_label, % format.1 . (prev_val := val) . format.2
			GuiControl, movedraw, % hwnd_label
		}
		Sleep 50
	}
	Return val
}

LLK_ControlGet(cHWND, GUI_name := "", subcommand := "")
{
	local

	If GUI_name
		GUI_name := GUI_name ": "
	GuiControlGet, parse, % GUI_name subcommand, % cHWND
	Return parse
}

LLK_ControlGetPos(cHWND, return_val := "")
{
	local

	ControlGetPos, x, y, width, height,, ahk_id %cHWND%
	Switch return_val
	{
		Case "x":
			Return x
		Case "y":
			Return y
		Case "w":
			Return width
		Case "h":
			Return height
		Default:
			Return {"x": x, "y": y, "w": width, "h": height, "xMax": x + width, "yMax": y + height}
	}
}

LLK_Drag(width, height, ByRef xPos, ByRef yPos, top_left := 0, gui_name := "", snap := 0, xOffset := 0, yOffset := 0, ignore_bounds := 0) ; top_left parameter: GUI will be aligned based on top-left corner
{
	local
	global vars, settings

	protect := (vars.pixelsearch.gamescreen.x1 < 8) ? 8 : vars.pixelsearch.gamescreen.x1 + 1, vars.general.drag := 1
	MouseGetPos, xMouse, yMouse

	If top_left
		xPos := xMouse - xOffset, yPos := yMouse - yOffset
	Else xPos := xMouse, yPos := yMouse

	If !gui_name
		gui_name := A_Gui

	If !gui_name
	{
		LLK_ToolTip("missing gui-name",,,,, "red")
		sleep 1000
		Return
	}

	If !ignore_bounds
	{
		xPos := (xPos < vars.monitor.x) ? vars.monitor.x : xPos, yPos := (yPos < vars.monitor.y) ? vars.monitor.y : yPos
		If (xPos >= vars.monitor.x + vars.monitor.w)
			xPos := vars.monitor.x + vars.monitor.w - 1
		If (yPos >= vars.monitor.y + vars.monitor.h)
			yPos := vars.monitor.y + vars.monitor.h - 1
	}

	If (xPos >= vars.monitor.x + vars.monitor.w / 2) && !top_left
		xTarget := xPos - width + 1 - xOffset
	Else xTarget := xPos + (!top_left ? xOffset : 0)

	If (yPos >= vars.monitor.y + vars.monitor.h / 2) && !top_left
		yTarget := yPos - height + 1 - yOffset
	Else yTarget := yPos + (!top_left ? yOffset : 0)

	If !ignore_bounds
	{
		If top_left && (xTarget + width > vars.monitor.x + vars.monitor.w)
			xTarget := vars.monitor.x + vars.monitor.w - width, xPos := xTarget
		If top_left && (yTarget + height > vars.monitor.y + vars.monitor.h)
			yTarget := vars.monitor.y + vars.monitor.h - height, yPos := yTarget
	}

	If snap && LLK_IsBetween(xMouse, vars.monitor.x + vars.client.xc * 0.9, vars.monitor.x + vars.client.xc * 1.1)
		xPos := "", xTarget := vars.monitor.x + vars.client.xc - width/2
	Else If snap && LLK_IsBetween(yMouse, vars.monitor.y + vars.client.yc * 0.9, vars.monitor.y + vars.client.yc * 1.1)
		yPos := "", yTarget := vars.monitor.y + vars.client.yc - height/2 + 1
	Else If !ignore_bounds
		xPos -= vars.monitor.x, yPos -= vars.monitor.y

	Gui, %gui_name%: Show, % (vars.client.stream ? "" : "NA ") "x" xTarget " y" yTarget
}

LLK_FontDefault()
{
	local
	global vars, settings

	Return LLK_IniRead("data\Resolutions.ini", vars.monitor.h "p", "font", 16)
}

LLK_FontDimensions(size, ByRef font_height_x, ByRef font_width_x)
{
	local
	global vars

	Gui, font_size: New, -DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow +Border
	Gui, font_size: Margin, 0, 0
	Gui, font_size: Color, Black
	Gui, font_size: Font, % "cWhite s"size, % vars.system.font
	Gui, font_size: Add, Text, % "Border HWNDhwnd", % "7"
	GuiControlGet, font_check_, Pos, % hwnd
	font_height_x := font_check_h
	font_width_x := font_check_w
	Gui, font_size: Destroy
}

LLK_FontSizeGet(height, ByRef font_width) ;returns a font-size that approximates the height passed to the function
{
	local
	global vars

	Gui, font_size: New, -DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow
	Gui, font_size: Margin, 0, 0
	Gui, font_size: Color, Black
	Loop
	{
		Gui, font_size: Font, % "cWhite s"A_Index, % vars.system.font
		Gui, font_size: Add, Text, % "Border HWNDhwnd", % "7"
		ControlGetPos,,, font_width, font_height,, % "ahk_id "hwnd
		check += (font_height > height) ? 1 : 0
		If check
		{
			Gui, font_size: Destroy ;it would be technically correct to return A_Index - 1 (i.e. the last index where font_height was still lower than height), but there is a lot of leeway with font-heights ;cont
			Return A_Index + 2 ;because every text exclusively uses lower-case letters
		}
	}
}

LLK_ImageCache(file, resize := "", use_height := "")
{
	local
	global vars, settings

	pBitmap := Gdip_CreateBitmapFromFile(file), resizeY := 10000
	If IsNumber(use_height)
		resize := 10000, resizeY := use_height
	If IsNumber(resize)
		pBitmap_resized := Gdip_ResizeBitmap(pBitmap, resize, resizeY, 1, 7, 1), Gdip_DisposeBitmap(pBitmap), pBitmap := pBitmap_resized
	pHBM := Gdip_CreateHBITMAPFromBitmap(pBitmap, 0), Gdip_DisposeImage(pBitmap)
	Return pHBM
}

LLK_Overlay(guiHWND, mode := "show", NA := 1, gui_name0 := "")
{
	local
	global vars, settings

	If Blank(guiHWND)
		Return

	If !Blank(gui_name0)
		vars.GUI.Push({"name": gui_name0, "hwnd": guiHWND, "show": 0, "dummy": ""})

	For index, val in vars.GUI
		If !Blank(LLK_HasVal(val, guiHWND))
		{
			gui_name := val.name, gui_index := index
			Break
		}

	If !InStr("showhide", guiHWND) && (Blank(gui_name) || Blank(gui_index))
		Return

	DetectHiddenWindows, On
	If (guiHWND = "hide")
	{
		For index, val in vars.GUI
		{
			If (val.hwnd = vars.hwnd.settings.main) && settings.features.betrayal && (vars.settings.active = "betrayal-info") || !WinExist("ahk_id " val.hwnd) || InStr(vars.hwnd.cheatsheet_menu.main "," vars.hwnd.searchstrings_menu.main "," vars.hwnd.leveltracker_screencap.main "," vars.hwnd.notepad.main "," vars.hwnd.leveltracker_editor.main "," vars.hwnd.leveltracker_gempickups.main, val.hwnd)
				Continue
			Gui, % val.name ": Hide"
		}
	}
	Else If (guiHWND = "show")
	{
		For index, val in vars.GUI
		{
			If !val.show || !WinExist("ahk_id " val.hwnd)
				Continue
			Gui, % val.name ": Show", % (NA ? "NA" : "")
		}
	}
	Else If (mode = "show") || (mode = "hide") && !Blank(gui_name0)
	{
		vars.GUI[gui_index].show := (mode = "hide" ? 0 : 1)
		Gui, %gui_name%: Show, % (mode = "show" ? (NA ? "NA" : "") : "Hide")
	}
	Else If (mode = "hide")
	{
		If WinExist("ahk_id " guiHWND)
			Gui, %gui_name%: Hide
		vars.GUI[gui_index].show := 0
	}
	Else If (mode = "destroy")
	{
		If WinExist("ahk_id " guiHWND)
			Gui, %gui_name%: Destroy
		If (key := LLK_HasVal(vars.hwnd, guiHWND))
			vars.hwnd.Delete(key)
	}
	Else If (mode = "check")
	{
		check := (WinExist("ahk_id " guiHWND) ? 1 : 0)
		DetectHiddenWindows, Off
		Return check
	}

	For index, val in vars.GUI ;check for GUIs that have already been destroyed
	{
		If !WinExist("ahk_id " val.hwnd)
			remove := index ";" remove
	}
	Loop, Parse, remove, `;
		If IsNumber(A_LoopField)
			vars.GUI.RemoveAt(A_LoopField)
	DetectHiddenWindows, Off
}

LLK_PanelDimensions(array, fSize, ByRef width, ByRef height, align := "left", header_offset := 0, margins := 1, min_width := 0, use_key := 0, font_style := "")
{
	local
	global vars

	Gui, panel_dimensions: New, -DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow
	Gui, panel_dimensions: Margin, 0, 0
	Gui, panel_dimensions: Color, Black
	Gui, panel_dimensions: Font, % "s"fSize + header_offset " cWhite" (font_style ? " " font_style : ""), % vars.system.font
	width := min_width ? 9999 : 0, height := 0, string := array.1

	If min_width
	{
		array := []
		Loop, % Max(LLK_InStrCount(string, " "), 1)
		{
			outer := A_Index, new_string := ""
			Loop, Parse, string, %A_Space%
				new_string .= A_LoopField . (outer = A_Index ? "`n" : " ")
			If (SubStr(new_string, 0) = "`n")
				new_string := SubStr(new_string, 1, -1)
			array.Push(new_string)
		}
	}

	For index, val in array
	{
		If use_key
			val := index
		font := InStr(val, "(/bold)") ? "bold" : "", font .= InStr(val, "(/underline)") ? (font ? " " : "") "underline" : "", font := !font ? "norm" : font
		Gui, panel_dimensions: Font, % (font_style ? font_style : font)
		val := StrReplace(StrReplace(StrReplace(val, "&&", "&"), "(/bold)"), "(/underline)"), val := StrReplace(val, "&", "&&")
		Gui, panel_dimensions: Add, Text, % align " HWNDhwnd Border", % header_offset && (index = 1) ? " " val : margins ? " " StrReplace(val, "`n", " `n ") " " : val
		Gui, panel_dimensions: Font, % "norm s"fSize
		WinGetPos,,, w, h, ahk_id %hwnd%
		height := (h > height) ? h : height
		width := (min_width && w < width || !min_width && w > width) ? w : width
		min_string := (w = width) ? val : min_string
	}

	Gui, panel_dimensions: Destroy
	;width := Format("{:0.0f}", width* 1.25)
	If min_width
		Return min_string
	While Mod(width, 2)
		width += 1
	While Mod(height, 2)
		height += 1
}

LLK_Progress(HWND_bar, key, HWND_control := "", key_wait := 1, reset_state := 0, color := "", reset_color := "", background := "", reset_background := "") ;HWND_bar = HWND of the progress bar, key = key that is held down to fill the progress bar, HWND_control = HWND of the button (to undo clipping)
{
	local
	global vars, settings

	If Blank(color)
		color := "Red"
	start := A_TickCount, val := 0
	Gui, progress_bar: New, % "-DPIScale +E0x20 +LastFound +AlwaysOnTop +ToolWindow -Caption +E0x02000000 +E0x00080000 HWNDhwnd"
	Gui, progress_bar: Margin, 0, 0
	WinSet, TransColor, Purple, ahk_id %hwnd%
	Gui, progress_bar: Add, Progress, % "x0 y0 w" settings.general.fWidth " h" 2*settings.general.fHeight " Vertical Range0-500 HWNDhwnd_bar Background" settings.general.cButtons " c" color
	Gui, progress_bar: Show, % "NA x" vars.general.xMouse - settings.general.fWidth/2 " y" vars.general.yMouse - 2*settings.general.fHeight

	While GetKeyState(key, "P")
	{
		GuiControl,, %HWND_bar%, % A_TickCount - start
		If (A_TickCount >= start + 600)
		{
			If key_wait
				KeyWait, % key
			val := 1
			Break
		}
		Sleep 20
	}
	Gui, progress_bar: Destroy
	Return val

	start := A_TickCount
	If !Blank(color)
		GuiControl, % "+c" color, %HWND_bar%
	If !Blank(background)
		GuiControl, % "+Background" background, %HWND_bar%
	While GetKeyState(key, "P")
	{
		GuiControl,, %HWND_bar%, % A_TickCount - start
		If (A_TickCount >= start + 600)
		{
			GuiControl,, %HWND_bar%, % reset_state
			If !Blank(reset_color)
				GuiControl, % "+c" reset_color, % HWND_bar
			If HWND_control
				GuiControl, movedraw, %HWND_control% ;redraw the button that was held down (otherwise the progress bar will remain on top of it)
			If key_wait
				KeyWait, % key
			Return 1
		}
		Sleep 20
	}
	GuiControl,, %HWND_bar%, % reset_state
	If !Blank(reset_color)
		GuiControl, % "+c" reset_color, % HWND_bar
	If !Blank(reset_background)
		GuiControl, % "+Background" reset_background, % HWND_bar
	If HWND_control
		GuiControl, movedraw, %HWND_control%
	Return 0
}

LLK_ToolTip(message, duration := 1, x := "", y := "", name := "", color := "White", size := "", align := "", trans := "", center := 0, background := "", center_text := 0, width := 0, border := "[]")
{
	local
	global vars, settings

	If !name
		name := 1

	vars.tooltip.wait := 1

	If !size
		size := settings.general.fSize

	If Blank(trans)
		trans := 255

	If align
		align := " " align

	xPos := InStr(x, "+") || InStr(x, "+-") ? vars.general.xMouse + StrReplace(x, "+") : (x != "") ? x : vars.general.xMouse
	yPos := InStr(y, "+") || InStr(y, "+-") ? vars.general.yMouse + StrReplace(y, "+") : (y != "") ? y : vars.general.yMouse

	Gui, tooltip%name%: New, % "-DPIScale +E0x20 +LastFound +AlwaysOnTop +ToolWindow -Caption +E0x02000000 +E0x00080000 HWNDhwnd"
	Gui, tooltip%name%: Color, Black
	Gui, tooltip%name%: Margin, % settings.general.fHeight//2, % settings.general.fHeight//3
	WinSet, TransColor, % "Purple" (trans != 255 ? " " trans : "")
	Gui, tooltip%name%: Font, % "s" size* (name = "update" ? 1.4 : 1) " cWhite", % vars.system.font
	vars.hwnd["tooltip_" name] := hwnd

	Gui, tooltip%name%: Add, Text, % (width ? "w" width " " : "") "c"color align (center_text ? " Center" : "") " BackgroundTrans", % message
	Gui, tooltip%name%: Add, Text, % "xp y+0 w2 h2 BackgroundTrans"
	Gui, tooltip%name%: Show, % "NA x10000 y10000 AutoSize"
	Gui, tooltip%name%: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel(hwnd, settings.general.slop, settings.general.radius, border, background)
	WinSet, Redraw,, % "ahk_id " hwnd
	Sleep 50
	WinGetPos,,, w, h, ahk_id %hwnd%

	If center
		xPos -= w//2

	xPos := (xPos + w > vars.monitor.x + vars.monitor.w) ? vars.monitor.x + vars.monitor.w - w : (xPos < vars.monitor.x ? vars.monitor.x : xPos)
	If IsNumber(y)
		yPos := (yPos + h > vars.monitor.y + vars.monitor.h) ? vars.monitor.y + vars.monitor.h - h : yPos
	Else yPos := (yPos - h < vars.monitor.y) ? vars.monitor.y + h : yPos

	Gui, tooltip%name%: Show, % "NA x"xPos " y"yPos - (y = "" || InStr(y, "+") || InStr(y, "-") ? h : 0)
	LLK_Overlay(hwnd, "show",, "tooltip" name)
	If duration
		vars.tooltip[hwnd] := A_TickCount + duration*1000
	vars.tooltip.wait := 0
}

LLK_WinGetPos(cHWND, return_val := "")
{
	local

	WinGetPos, x, y, width, height, ahk_id %cHWND%
	Switch return_val
	{
		Case "array":
			Return [x, y, width, height]
		Case "x":
			Return x
		Case "y":
			Return y
		Case "w":
			Return width
		Case "h":
			Return height
		Default:
			Return {"x": x, "y": y, "w": width, "h": height, "xMax": x + width, "yMax": y + height}
	}
}

RGB_Convert(RGB)
{
	local

	If InStr(RGB, " ")
	{
		Loop, Parse, RGB, % A_Space
			If (A_Index < 4)
				converted .= Format("{:02X}", A_LoopField)
		Return converted
	}
	Else If !RGB
		RGB := "000000"
	Else If (StrLen(RGB) > 6)
		RGB := SubStr(RGB, 5)
	For index, val in ["red", "green", "blue"]
		%val% := Format("{:i}", "0x" SubStr(RGB, 1 + 2*(index - 1), 2))
	Return [red, green, blue]
}

RGB_Max(RGB, RGB2)
{
	local

	sum := sum2 := 0
	For index, val in ["", 2]
		For index, cVal in RGB_Convert(RGB%val%)
			sum%val% += cVal
	Return (sum > sum2 ? RGB : RGB2)
}

RGB_Middle(RGB, RGB2 := "000000", gray := 0)
{
	local

	RGB_vals := RGB_Convert(RGB), sum := 0
	If gray
	{
		For index, val in RGB_vals
			sum += val 
		avg := sum//3, max := Max(RGB_vals*)

		If !(max = RGB_vals.1 || max = RGB_vals.2) && (avg < 150) || (avg <= 75)
			RGB2 := "FFFFFF"
		Else RGB2 := "000000"
		Return RGB_Middle(RGB_Convert(avg " " avg " " avg), RGB2)
	}
	For index, val in RGB_Convert(RGB2)
		new_rgb .= (val + RGB_vals[index])//2 " "
	Return RGB_Convert(new_rgb)
}

RGB_Picker(RGB := "", colors := "", color := "Black")
{
	local
	global vars, settings
	static palette, hwnd_r, hwnd_g, hwnd_b, hwnd_edit_r, hwnd_edit_g, hwnd_edit_b, hwnd_final, sliders

	If IsObject(colors)
	{
		palette := []
		For hex in colors
			palette.Push([hex])
		;palette := [palette]
	}
	Else If !palette
	{
		palette := []
		palette.Push(["330000", "660000", "990000", "CC0000", "FF0000", "FF3333", "FF6666", "FF9999", "FFCCCC"])
		palette.Push(["331900", "663300", "994C00", "CC6600", "FF8000", "FF9933", "FFB266", "FFCC99", "FFE5CC"])
		palette.Push(["333300", "666600", "999900", "CCCC00", "FFFF00", "FFFF33", "FFFF66", "FFFF99", "FFFFCC"])
		palette.Push(["193300", "336600", "4C9900", "66CC00", "80FF00", "99FF33", "B2FF66", "CCFF99", "E5FFCC"])
		palette.Push(["003300", "006600", "009900", "00CC00", "00FF00", "33FF33", "66FF66", "99FF99", "CCFFCC"])
		palette.Push(["003319", "006633", "00994C", "00CC66", "00FF80", "33FF99", "66FFB2", "99FFCC", "CCFFE5"])
		palette.Push(["003333", "006666", "009999", "00CCCC", "00FFFF", "33FFFF", "66FFFF", "99FFFF", "CCFFFF"])
		palette.Push(["001933", "003366", "004C99", "0066CC", "0080FF", "3399FF", "66B2FF", "99CCFF", "CCE5FF"])
		palette.Push(["000033", "000066", "000099", "0000CC", "0000FF", "3333FF", "6666FF", "9999FF", "CCCCFF"])
		palette.Push(["190033", "330066", "4C0099", "6600CC", "7F00FF", "9933FF", "B266FF", "CC99FF", "E5CCFF"])
		palette.Push(["330033", "660066", "990099", "CC00CC", "FF00FF", "FF33FF", "FF66FF", "FF99FF", "FFCCFF"])
		palette.Push(["330019", "660033", "99004C", "CC0066", "FF007F", "FF3399", "FF66B2", "FF99CC", "FFCCE5"])
		palette.Push(["000000", "202020", "404040", "606060", "808080", "A0A0A0", "C0C0C0", "E0E0E0", "FFFFFF"])
	}

	If (A_Gui = "RGB_palette")
	{
		Loop, Parse, % "rgb"
			If (RGB = hwnd_%A_LoopField%)
				GuiControl,, % hwnd_edit_%A_LoopField%, % (input := LLK_ControlGet(RGB))
			Else If (RGB = hwnd_edit_%A_LoopField%)
			{
				If ((input := LLK_ControlGet(RGB)) > 255)
				{
					GuiControl, -gRGB_Picker, % RGB
					GuiControl,, % RGB, % (input := 255)
					GuiControl, +gRGB_Picker, % RGB
				}
				GuiControl,, % hwnd_%A_LoopField%, % input
			}
		Return
	}

	hwnd_GUI := {}, vars.RGB_picker := {"cancel": 0}
	Gui, RGB_palette: New, -Caption -DPIScale +LastFound +ToolWindow +AlwaysOnTop +Border +E0x02000000 +E0x00080000 HWNDhwnd_palette, Exile UI: RGB-Picker
	Gui, RGB_palette: Color, % color
	Gui, RGB_palette: Font, % "s" settings.general.fSize " cWhite", % vars.system.font
	Gui, RGB_palette: Margin, % settings.general.fWidth, % settings.general.fWidth

	For index0, val0 in palette
		For index, val in val0
		{
			style := (A_Index = 1) ? "Section " (index0 != 1 ? "ys x+-1" : "") : "xs y+" (LLK_IsBetween(index, 5, 6) ? settings.general.fWidth / 5 : -1), columns := index0
			Gui, RGB_palette: Add, Text, % style " Center 0x200 BackgroundTrans HWNDhwnd_" val " w" settings.general.fWidth * 2 " h" settings.general.fWidth * 2 " c" (index >= 5 || RegExMatch(val, "i)00FF00|00FFFF|FFA500|FFFF00|FFFFFF") ? "Black" : "White"), % (RGB = val) ? "X" : ""
			If (RGB = val)
				marked := val
			Gui, RGB_palette: Add, Progress, % "xp yp Disabled Background646464 c" val " w" settings.general.fWidth * 2 " h" settings.general.fWidth * 2 " HWNDhwnd", 100
			hwnd_GUI[hwnd] := """" val """"
		}

	If !colors
	{
		For index, val in RGB_Convert(RGB)
		{
			letter := (index = 1 ? "R" : (index = 2 ? "G" : "B"))
			Gui, RGB_palette: Add, Text, % "Section Border Center " (index = 1 ? "x" settings.general.fWidth " y+-1" : "xs y+-1") " w" settings.general.fWidth*3, % letter
			Gui, RGB_palette: Add, Slider, % "ys x+-1 hp Border Range0-255 Tooltip gRGB_Picker HWNDhwnd_" letter " w" settings.general.fWidth*20 - 9, % val
			Gui, RGB_palette: Font, % "s" settings.general.fSize - 4
			Gui, RGB_palette: Add, Edit, % "ys Number Right Limit3 x+-1 hp cBlack gRGB_Picker HWNDhwnd_edit_" letter " w" settings.general.fWidth*3 - 1, % val
			Gui, RGB_palette: Font, % "s" settings.general.fSize
		}
		Gui, RGB_palette: Add, Progress, % "Disabled Section xs y+-1 w" settings.general.fWidth*3 " hp Background646464 c" (Blank(RGB) ? "000000" : RGB), 100
		Gui, RGB_palette: Add, Pic, % "ys x+-1 hp-2 w-1 Border", % "HBitmap:*" vars.pics.global.arrow_right
		Gui, RGB_palette: Add, Progress, % "Disabled ys x+-1 w" settings.general.fWidth*3 " hp HWNDhwnd_final Background646464 c" (Blank(RGB) ? "000000" : RGB), 100
	}
	Gui, RGB_palette: Add, Text, % (colors ? "hp " : "") "ys x+-1 Border HWNDhwnd_save 0x200", % " " Lang_Trans("global_apply") " "

	Gui, RGB_palette: Show, % "NA x10000 y10000"
	WinGetPos,,, w, h, ahk_id %hwnd_palette%
	xPos := vars.general.xMouse - w/2, yPos := vars.general.yMouse - h/2, Gui_CheckBounds(xPos, yPos, w, h)

	ControlFocus,, ahk_id %hwnd_save%
	Gui, RGB_palette: Show, % "x" xPos " y" yPos
	WinWait, ahk_id %hwnd_palette%,, 2

	While Blank(picked_rgb) && !vars.RGB_picker.cancel && WinActive("ahk_id " hwnd_palette)
	{
		KeyWait, LButton, D T0.1
		If !ErrorLevel && hwnd_GUI.HasKey(vars.general.cMouse)
			hover_last := vars.general.cMouse, rgb := StrReplace(hwnd_GUI[hover_last], """")
		Else If !ErrorLevel && (vars.general.cMouse = hwnd_save)
			picked_rgb := current_rgb
		Else
		{
			If !colors
			{
				current_rgb := ""
				Loop, Parse, % "rgb"
					current_rgb .= Format("{:02X}", LLK_ControlGet(hwnd_%A_LoopField%))
				GuiControl, +c%current_rgb%, % hwnd_final

				If (current_rgb != marked)
					GuiControl, Text, % hwnd_%marked%, % ""
				If (hwnd_%current_rgb%)
				{
					GuiControl, Text, % hwnd_%current_rgb%, % "X"
					marked := current_rgb
				}
			}
			Else current_rgb := marked
			Sleep 10
			Continue
		}
		KeyWait, LButton
		If (rgb != rgb_last)
		{
			rgb_last := rgb, sliders := RGB_Convert(rgb)
			For index, val in ["r", "g", "b"]
			{
				If !colors
				{
					GuiControl,, % hwnd_%val%, % sliders[index]
					GuiControl,, % hwnd_edit_%val%, % sliders[index]
				}
				GuiControl, Text, % hwnd_%marked%, % ""
				GuiControl, Text, % hwnd_%rgb%, % "X"
				marked := rgb
			}
		}
	}
	KeyWait, LButton
	Gui, RGB_palette: Destroy
	vars.Delete("RGB_picker")
	If colors
		palette := ""
	Return picked_rgb
}

ToolTip_Mouse(mode := "", timeout := 0)
{
	local
	global vars, settings
	static name, start

	If mode
	{
		If (mode = "reset")
			name := "", start := ""
		Else
		{
			vars.tooltip_mouse := {"name": mode, "timeout": timeout}
			SetTimer, ToolTip_Mouse, 10
		}
		Return
	}

	Switch vars.tooltip_mouse.name
	{
		Case "chromatics":
			text := Lang_Trans("omnikey_chromes") . "`n" . Lang_Trans("omnikey_escape")
			If GetKeyState("V", "P")
			{
				SetTimer, ToolTip_Mouse, Delete
				KeyWait, V
				Sleep, 100
				vars.tooltip_mouse := ""
			}
		Case "cluster":
			text := Lang_Trans("omnikey_clustersearch") . "`n" . Lang_Trans("omnikey_escape")
			If GetKeyState("Control", "P") && GetKeyState("F", "P")
			{
				SetTimer, ToolTip_Mouse, Delete
				Clipboard := vars.omnikey.item.cluster_enchant
				KeyWait, F
				Sleep, 100
				SendInput, ^{a}^{v}
				Sleep, 100
				vars.tooltip_mouse := ""
			}
		Case "searchstring":
			text := Lang_Trans("omnikey_scroll") . " " . (InStr(vars.searchstrings.clipboard, ";") ? "" : vars.searchstrings.active.3 "/" vars.searchstrings.active.4) . "`n" . Lang_Trans("omnikey_escape")
		Case "killtracker":
			text := Lang_Trans("maptracker_kills")
		Case "lab":
			text := "-> " . Lang_Trans("omnikey_labimport") . "`n-> " . Lang_Trans("omnikey_labimport", 2) . "`n-> " . Lang_Trans("omnikey_labimport", 3) . "`n-> " . Lang_Trans("omnikey_labimport", 4) . "`n-> " . Lang_Trans("omnikey_labimport", 5) . "`n-> " Lang_Trans("omnikey_labimport", 6) . "`n" . Lang_Trans("omnikey_escape")
	}

	If vars.tooltip_mouse.timeout && WinActive("ahk_group poe_window") && IsNumber(start) && (A_TickCount >= start + 1000) || GetKeyState("ESC", "P") && (name != "killtracker") || !vars.tooltip_mouse
	{
		Gui, tooltip_mouse: Destroy
		vars.hwnd.Delete("tooltip_mouse"), name := "", start := "", vars.tooltip_mouse := ""
		SetTimer, ToolTip_Mouse, Delete
		Return
	}

	If vars.hwnd.tooltip_mouse.main && !WinExist("ahk_id " vars.hwnd.tooltip_mouse.main) || (name != vars.tooltip_mouse.name)
	{
		start := A_TickCount
		Gui, tooltip_mouse: New, % "-DPIScale +E0x20 +LastFound +AlwaysOnTop +ToolWindow -Caption +Border HWNDhwnd +E0x02000000 +E0x00080000"
		Gui, tooltip_mouse: Color, Black
		Gui, tooltip_mouse: Margin, % settings.general.fwidth / 2, 0
		WinSet, Transparent, 255
		Gui, tooltip_mouse: Font, % "s"settings.general.fSize " cWhite", % vars.system.font
		Gui, tooltip_mouse: Add, Text, % "HWNDhwnd1"(vars.tooltip_mouse.name = "searchstring" ? " w"settings.general.fWidth*14 : ""), % text
		vars.hwnd.tooltip_mouse := {"main": hwnd, "text": hwnd1}
	}

	name := vars.tooltip_mouse.name
	MouseGetPos, xPos, yPos
	Gui, tooltip_mouse: Show, % "NA x"xPos + settings.general.fWidth*3 " y"yPos
}
