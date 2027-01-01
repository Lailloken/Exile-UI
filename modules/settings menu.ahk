Settings_actdecoder()
{
	local
	global vars, settings
	static fSize, wOpacity

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth
	enabled := settings.features.actdecoder

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_actdecoder2", " " Lang_Trans("global_enable") " ", "settings_actdecoder enable", "hwnd.settings.enable", slop,,, cButtons, enabled)

	If enabled && (changes := vars.help.settings["recentchanges act-decoder"].Count())
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges act-decoder",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, !enabled, 0, !enabled],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Act‐Decoder"}

	If !enabled
		Return

	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",, [0, slop, 0, slop],,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"
	FileDelete, % "img\GUI\act-decoder\Exile-UI*"
	Loop, Files, % "img\GUI\act-decoder\Exile-UI*", D
		FileRemoveDir, % A_LoopFilePath, 1

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_opacity",,, 1), Lang_Trans("global_zoom",,, 1)], fSize, wOpacity, hOpacity)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_actdecoder_download")
	Gui, %GUI%: Font, norm

	If !vars.actdecoder.file_list.Count() || vars.actdecoder.updater.available
	{
		If FileExist("img\GUI\act-decoder\Exile-UI*")
		{
			Gui, %GUI%: Add, Text, % "Section xs cFF8000 BackgroundTrans", % Lang_Trans("m_actdecoder_leftover")
			Gui_Label(GUI, "Section xs gSettings_actdecoder2", " " Lang_Trans("global_openfolder") " ", "settings_actdecoder folder", "hwnd.settings.open_folder", slop,,, cButtons)
			Return
		}
		Else If !vars.actdecoder.file_list.Count()
			Gui, %GUI%: Add, Text, % "Section xs cFF8000 BackgroundTrans", % Lang_Trans("m_actdecoder_download", 2)
		Else Gui_Label(GUI, "Section xs cLime", " " Lang_Trans("global_update", 2) " ",,, [slop, 0, slop, 0])

		If vars.actdecoder.updater.check.requires && (vars.actdecoder.updater.check.requires > vars.actdecoder.tool_version)
			Gui, %GUI%: Add, Text, % "Section xs y+0 hp cFF8000 BackgroundTrans", % Lang_Trans("m_actdecoder_required")
		Else Gui_Label(GUI, "ys x+0 gSettings_actdecoder2", " " Lang_Trans("global_download") " ",, "hwnd.settings.dload_layouts", [0, slop, 0, slop],,, cButtons)

		If !vars.actdecoder.file_list.Count()
			Return
	}
	Else If Blank(vars.actdecoder.updater.last) || (LLK_TimeElapsed(vars.actdecoder.updater.last, "seconds") >= 60)
		Gui_Label(GUI, "Section xs gSettings_actdecoder2", " " Lang_Trans("global_update", 3) " ",, "hwnd.settings.dload_check", slop,,, cButtons)
	Else
	{
		If (vars.actdecoder.updater.check = "failed")
			Gui, %GUI%: Add, Text, % "Section xs h" settings.general.fHeight " cFF8000 BackgroundTrans", % Lang_Trans("m_actdecoder_failed")
		Else If (vars.actdecoder.updater.check.version = vars.actdecoder.version)
			Gui, %GUI%: Add, Text, % "Section xs h" settings.general.fHeight " cLime BackgroundTrans", % Lang_Trans("m_actdecoder_success")
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_hotkey", 2,, 1) " ", "settings_actdecoder hotkey", ["hwnd.settings.hotkey_label", "_bar"], [slop, slop, 0, 0])
	Gui_Label(GUI, "Hidden xp yp wp Center cRed gSettings_actdecoder2", Lang_Trans("global_save"),, ["hwnd.settings.hotkey_save", "_bar"], [slop, slop, 0, 0],, "Push FF0000", cButtons)
	Gui_Label(GUI, "xs y+0 wp",, "settings_hotkeys formatting",, [0, 0, slop, slop],,, "0x01000000")
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp cBlack Border Center gSettings_actdecoder2 HWNDhwnd", % settings.actdecoder.hotkey
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.hotkey := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting")

	Gui_Label(GUI, "Section ys w" wOpacity " Right", Lang_Trans("global_opacity",,, 1) " ", "settings_actdecoder layouts opacity",, [slop, 0, 0, 0])
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center", settings.actdecoder.trans_zones, "settings_actdecoder layouts opacity|", "hwnd.settings.zonesopac_text",,,, 0)
	Gui_Label(GUI, "ys x+0 w" 2*fWidth " Center gSettings_actdecoder2", "–", "settings_actdecoder layouts opacity||", "hwnd.settings.zonesopac_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 2*fWidth " Center gSettings_actdecoder2", "+", "settings_actdecoder layouts opacity|||", "hwnd.settings.zonesopac_plus", [0, slop, 0, 0],,, cButtons)

	Gui_Label(GUI, "Section xs y+0 w" wOpacity " Right", Lang_Trans("global_zoom",,, 1) " ", "settings_actdecoder layouts locked zoom",, [0, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center", settings.actdecoder.sLayouts1, "settings_actdecoder layouts locked zoom|", "hwnd.settings.zoneszoom_text",,,, 0)
	Gui_Label(GUI, "ys x+0 w" 2*fWidth " Center gSettings_actdecoder2", "–", "settings_actdecoder layouts locked zoom||", "hwnd.settings.zoneszoom_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 2*fWidth " Center gSettings_actdecoder2", "+", "settings_actdecoder layouts locked zoom|||", "hwnd.settings.zoneszoom_plus", [0, 0, 0, slop],,, cButtons)

	If !Blank(settings.actdecoder.xLayouts . settings.actdecoder.yLayouts)
		Gui_Label(GUI, "Section xs x" x_anchor, " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
		, Gui_Label(GUI, "ys x+0 gSettings_actdecoder2", " " Lang_Trans("global_reset", 3) " ", "settings_actdecoder position reset", "hwnd.settings.reset_position", [0, 1, 0, 1],,, cButtons)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_credits") . Lang_Trans("global_colon")
	Gui, %GUI%: Font, norm

	If !vars.poe_version
	{
		Gui, %GUI%: Add, Text, % "Section xs BackgroundTrans", % ">> CyclonDefinitiv's "
		hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " layout guide ", "settings_website||",, slop,,, cButtons), vars.URLs[hwnd.text] := "https://www.definitivguide.com/"
		Gui, %GUI%: Add, Text, % "Section xs BackgroundTrans", % ">> lailloken (compilation && editing)"
	}
	Else
	{
		Gui, %GUI%: Add, Text, % "Section xs BackgroundTrans", % ">> poe 2 campaign codex discord"
		Gui, %GUI%: Add, Text, % "Section xs BackgroundTrans", % ">> lailloken (compilation && editing)"
	}
}

Settings_actdecoder2(cHWND := "")
{
	local
	global vars, settings
	static wait

	If wait
		Return
	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "reset_position")
		KeyWait, LButton
	If (check = "enable")
	{
		IniWrite, % (settings.features.actdecoder := !settings.features.actdecoder), % "ini" vars.poe_version "\config.ini", Features, enable act-decoder
		Hotkey, If, vars.actdecoder.zones[vars.log.areaID] && WinActive("ahk_group poe_ahk_window")
		If !settings.features.actdecoder
		{
			vars.actdecoder.layouts_lock := 0, LLK_Overlay(vars.hwnd.actdecoder.main, "destroy"), vars.hwnd.actdecoder.main := ""
			If !Blank(settings.actdecoder.hotkey)
				Hotkey, % Hotkeys_Convert(settings.actdecoder.hotkey), Actdecoder_Hotkey, Off
		}
		Else If !Blank(settings.actdecoder.hotkey)
			Hotkey, % Hotkeys_Convert(settings.actdecoder.hotkey), Actdecoder_Hotkey, On
		Settings_menu("actdecoder")
	}
	Else If (check = "open_folder")
	{
		Run, explore img\GUI\act-decoder\
		Settings_menuClose()
	}
	Else If (check = "dload_check")
	{
		Actdecoder_UpdateCheck()
		Settings_menu("actdecoder")
	}
	Else If (check = "dload_layouts")
	{
		wait := 1, failed := 0
		LLK_ToolTip(Lang_Trans("global_downloading"), 0,,, "dload_layout", "Lime")
		UrlDownloadToFile, % "https://github.com/Lailloken/Exile-UI/archive/refs/heads/layouts" StrReplace(vars.poe_version, " ", "_") ".zip", % "img\GUI\act-decoder\Exile-UI-layouts.zip"
		If ErrorLevel || !FileExist("img\GUI\act-decoder\Exile-UI*.zip")
			failed := 1
		LLK_Overlay(vars.hwnd.tooltip_dload_layout, "destroy")
		If !failed
		{
			LLK_ToolTip(Lang_Trans("global_extracting"), 0,,, "dload_layout", "Lime")
			FileCopyDir, % "img\GUI\act-decoder\Exile-UI-layouts.zip", % "img\GUI\act-decoder\", 1
			If ErrorLevel
				failed := 1
			LLK_Overlay(vars.hwnd.tooltip_dload_layout, "destroy")

			If !failed
			{
				LLK_ToolTip(Lang_Trans("global_copying"), 0,,, "dload_layout", "Lime")
				Loop, Files, % "img\GUI\act-decoder\Exile-UI-layouts" StrReplace(vars.poe_version, " ", "_") "\*", DF
				{
					If InStr(A_LoopFilePath, ".json")
						FileMove, % A_LoopFilePath, % "img\GUI\act-decoder\", 1
					Else FileMoveDir, % A_LoopFilePath, % "img\GUI\act-decoder\zones" vars.poe_version, 2

					If ErrorLevel
					{
						failed := 1
						FileDelete, % "img\GUI\act-decoder\*" vars.poe_version ".json"
						FileRemoveDir, % "img\GUI\act-decoder\zones" vars.poe_version, 1
						Break
					}
				}
				LLK_Overlay(vars.hwnd.tooltip_dload_layout, "destroy")
			}
		}
		Init_actdecoder(failed ? 2 : 1)
		wait := 0, vars.actdecoder.updater.last := A_NowUTC
		Settings_menu("actdecoder")
		If failed
			LLK_ToolTip(Lang_Trans("global_fail"), 3,,,, "Red")
	}
	Else If (check = "hotkey")
	{
		input := LLK_ControlGet(cHWND)
		GuiControl, % "+c" (input != settings.actdecoder.hotkey ? "Red" : "Black"), % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % (input != settings.actdecoder.hotkey ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkey_save
		GuiControl, % (input != settings.actdecoder.hotkey ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkey_save_bar
		GuiControl, % (input != settings.actdecoder.hotkey ? "+" : "-") "Hidden", % vars.hwnd.settings.hotkey_label
		GuiControl, % (input != settings.actdecoder.hotkey ? "+" : "-") "Hidden", % vars.hwnd.settings.hotkey_label_bar
	}
	Else If (check = "hotkey_save")
	{
		input := LLK_ControlGet(vars.hwnd.settings.hotkey)
		If !(Blank(input) || Hotkeys_VK(input))
		{
			LLK_ToolTip(Lang_Trans("m_hotkeys_error"), 1.5,,,, "Red")
			Return
		}
		Hotkey, If, vars.actdecoder.zones[vars.log.areaID] && WinActive("ahk_group poe_ahk_window")
		If !Blank(settings.actdecoder.hotkey)
			Hotkey, % Hotkeys_Convert(settings.actdecoder.hotkey), Actdecoder_Hotkey, Off
		If !Blank(input)
			Hotkey, % Hotkeys_Convert(input), Actdecoder_Hotkey, On
		IniWrite, % """" (settings.actdecoder.hotkey := input) """", % "ini" vars.poe_version "\act-decoder.ini", settings, alternative hotkey
		GuiControl, +cBlack, % vars.hwnd.settings.hotkey
		GuiControl, movedraw, % vars.hwnd.settings.hotkey
		GuiControl, +Hidden, % vars.hwnd.settings.hotkey_save
		GuiControl, +Hidden, % vars.hwnd.settings.hotkey_save_bar
		GuiControl, -Hidden, % vars.hwnd.settings.hotkey_label
		GuiControl, -Hidden, % vars.hwnd.settings.hotkey_label_bar
	}
	Else If InStr(check, "zonesopac_")
	{
		If (settings.actdecoder.trans_zones = 1) && (control = "minus") || (settings.actdecoder.trans_zones = 10) && (control = "plus")
			Return

		IniWrite, % (settings.actdecoder.trans_zones += (control = "plus") ? 1 : -1), % "ini" vars.poe_version "\act-decoder.ini", settings, zone transparency
		If WinExist("ahk_id " vars.hwnd.actdecoder.main)
			WinSet, TransColor, % "Green " (settings.actdecoder.trans_zones * 25), % "ahk_id " vars.hwnd.actdecoder.main

		GuiControl, Text, % vars.hwnd.settings["zonesopac_text"], % settings.actdecoder.trans_zones
		GuiControl, movedraw, % vars.hwnd.settings["zonesopac_text"]
	}
	Else If InStr(check, "zoneszoom_")
	{
		If (settings.actdecoder.sLayouts1 = 0) && (control = "minus") || (settings.actdecoder.sLayouts1 = 5) && (control = "plus")
			Return

		IniWrite, % (settings.actdecoder.sLayouts1 += (control = "plus") ? 1 : -1), % "ini" vars.poe_version "\act-decoder.ini", settings, zone-layouts locked size
		If WinExist("ahk_id " vars.hwnd.actdecoder.main)
			Actdecoder_ZoneLayouts(2)

		GuiControl, Text, % vars.hwnd.settings["zoneszoom_text"], % settings.actdecoder.sLayouts1
		GuiControl, movedraw, % vars.hwnd.settings["zoneszoom_text"]
	}
	Else If (check = "reset_position")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.reset_position_bar, "LButton")
		{
			IniWrite, % (settings.actdecoder.xLayouts := ""), % "ini" vars.poe_version "\act-decoder.ini", settings, zone-layouts x
			IniWrite, % (settings.actdecoder.yLayouts := ""), % "ini" vars.poe_version "\act-decoder.ini", settings, zone-layouts y
			If WinExist("ahk_id " vars.hwnd.actdecoder.main)
				Actdecoder_ZoneLayouts()
		}
		Else Return
	}
	Else LLK_ToolTip("no action")

	If (check != "hotkey") && InStr("enable, generic, hotkey_save", check) && WinExist("ahk_id " vars.hwnd.leveltracker.main)
		Leveltracker_Progress()
}

Settings_addons(mode := 0)
{
	local
	global vars, settings, db
	static fSize, wEnable

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight
	cDisabled := settings.general.cDisabled

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_addons2", " " Lang_Trans("global_enable") " ", "settings_addons enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.addons)

	If settings.features.addons && vars.help.settings["recentchanges add-ons"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges add-ons",, 1)
	;Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	;hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, slop,,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Enchant-Finder"}

	If !settings.features.addons
	{
		Gui, %Gui%: Add, Text, % "Hidden Section xs y+" vars.settings.spacing " w" settings.general.fWidth * vars.settings.min_width " HWNDhwnd cRed", % Lang_Trans("m_addons_failed")
		vars.hwnd.settings.addons_failed := hwnd
		Return
	}

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_enable"), Lang_Trans("global_delete", 3)], fSize, wEnable, hEnable)
		For key, hbm in vars.pics.settings_addons
			DeleteObject(hbm)
		vars.pics.settings_addons := {}
	}

	If !mode
		For key, val in vars.addons.list
			vars.addons.list[key].Delete("deleted")
	deletion := LLK_HasKey(vars.addons.list, "deleted",,,, 1)

	Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " cFF8000 BackgroundTrans", % Lang_Trans("m_addons_warning")
	Gui_Label(GUI, "Section xs " (deletion ? "c" cDisabled : "gSettings_addons2"), " " Lang_Trans("global_import") " ", (!deletion ? "settings_addons import" : ""), "hwnd.settings.import", slop,,, (deletion ? 0 : cButtons))

	Gui_Label(GUI, (deletion ? "" : "Hidden ") "ys gSettings_addons2 cRed", " " Lang_Trans("global_restart") " ",, ["hwnd.settings.restart", "_bar"], slop,, "push FF0000", cButtons)
	If vars.addons.list.Count()
	{
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_addons_list")
		Gui, %GUI%: Font, norm
	}

	For key, val in vars.addons.list
	{
		vars.addons.list[key].enabled_provisional := val.enabled, label := ((deleted := val.deleted) ? Lang_Trans("global_delete", 3) : Lang_Trans("global_enable"))
		Gui_Label(GUI, "Section xs w" wEnable " Center c" (deleted ? "Red" : (val.enabled ? "Lime" : cDisabled) " gSettings_addons2"), label,, ["hwnd.settings.enable_" key, "_bar"], [slop, 0, slop, 0],, (deleted ? "push FF0000" : ""), (deleted ? 0 : cButtons))
		Gui, %GUI%: Add, Pic, % "xp yp BackgroundTrans", % "HBitmap:" Gui_BackgroundPanel([vars.hwnd.settings["enable_" key "_bar"]], [slop, 0, slop, 0],, "push FF0000", cButtons)

		Gui_Label(GUI, "ys x+0 w" fHeight " Center" (deleted ? "" : " gSettings_addons2"), "x", (deleted ? "" : "settings_addons delete" handle), ["hwnd.settings.delete_" key, "_bar"],,, (deleted ? "push FF0000" : ""), (deleted ? 0 : cButtons))
		Gui, %GUI%: Add, Pic, % "xp yp BackgroundTrans", % "HBitmap:" Gui_BackgroundPanel([vars.hwnd.settings["delete_" key "_bar"]],,, "push FF0000", cButtons)

		Gui_Label(GUI, "ys x+0 w" fHeight " Center" (deleted ? "" : " gSettings_addons2"), "?", (deleted ? "" : "settings_addons about" handle), ["hwnd.settings.info_" key, "_bar"],,, (deleted ? "push FF0000" : ""), (deleted ? 0 : cButtons))
		Gui, %GUI%: Add, Pic, % "xp yp BackgroundTrans", % "HBitmap:" Gui_BackgroundPanel([vars.hwnd.settings["info_" key "_bar"]],,, "push FF0000", cButtons)

		If !vars.pics.settings_addons.settings
			vars.pics.settings_addons.settings := LLK_ImageCache("img\GUI\settings\general.png",, settings.general.fHeight - 2)

		Gui, %GUI%: Add, Pic, % hidden "ys x+1 yp+1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.settings_addons.settings
		Gui_Label(GUI, "xp-1 yp-1 w" fHeight (!deleted && val.enabled ? " gSettings_addons2" : ""),,, ["hwnd.settings.settings_" key, "_bar"], [0, slop, 0, slop],, (deleted ? "push FF0000" : ""), (deleted ? 0 : cButtons))
		Gui, %GUI%: Add, Pic, % "xp yp BackgroundTrans", % "HBitmap:" Gui_BackgroundPanel([vars.hwnd.settings["settings_" key "_bar"]], [0, slop, 0, slop],, "push FF0000", cButtons)
		vars.hwnd.help_tooltips["settings_addons settings" handle] := (!deleted && val.enabled ? hwnd : ""), handle .= "|"
		Gui, %GUI%: Add, Text, % "ys hp BackgroundTrans c" (deleted ? "Red" : (val.enabled ? "White" : cDisabled)), % LLK_StringCase(key)
	}
}

Settings_addons2(cHWND)
{
	local
	global vars, settings, json

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegexMatch(check, "i)info_|delete_")
		KeyWait, LButton

	Switch
	{
		Case (check = "enable"):
		If !settings.features.addons
		{
			If Gui_MsgBox("addon warning", "(color:Red)" Lang_Trans("global_warning"), [Lang_Trans("m_addons_warning2"), Lang_Trans("m_addons_warning2", 2), Lang_Trans("msg_proceed")],, ["yes", "no"])
			{
				FileCreateDir, % "add-ons"
				Sleep, 100
				If !FileExist("add-ons")
				{
					GuiControl, -Hidden, % vars.hwnd.settings.addons_failed
					Return
				}
			}
			Else Return
		}
		Else If vars.addons.enabled
		{
			If Gui_MsgBox("addons disable",, [Lang_Trans("m_addons_disable"), Lang_Trans("msg_proceed")],, ["yes", "no"], "Center")
			{
				FileDelete, % "add-ons\loader" vars.poe_version
				IniWrite, % (settings.features.addons := !settings.features.addons), % "ini" vars.poe_version "\config.ini", features, enable add-ons
				IniWrite, addons, % "ini" vars.poe_version "\config.ini", versions, reload settings
				LLK_Restart()
			}
			Else Return
		}
		IniWrite, % (settings.features.addons := !settings.features.addons), % "ini" vars.poe_version "\config.ini", features, enable add-ons
		Settings_menu()
		;######################################################
		Case (check = "restart"):
		FileDelete, % "add-ons\loader" vars.poe_version
		FileDelete, % "add-ons\delete"
		For key, val in vars.addons.list
			If val.deleted
				delete .= (delete ? "`n" : "") val.info.name
			Else If val.enabled_provisional && FileExist("add-ons\" val.info.name "\" val.info.classname ".ahk")
				dump .= (dump ? "`n" : "") "#Include add-ons\" val.info.name "\" val.info.classname ".ahk"

		If dump
			file := FileOpen("add-ons\loader" vars.poe_version, "w", "UTF-8-RAW"), file.Write(dump), file.Close()
		If delete
			file := FileOpen("add-ons\delete", "w", "UTF-8-RAW"), file.Write(delete), file.Close()
		IniWrite, addons, % "ini" vars.poe_version "\config.ini", versions, reload settings
		LLK_Restart()
		;######################################################
		Case (check = "import"):
		If !InStr(Clipboard, "github.com/")
		{
			LLK_ToolTip(Lang_Trans("global_errorname", 2),,,,, "Red")
			Return
		}
		FileDelete, add-ons\*.zip
		If FileExist("add-ons\*.zip")
		{
			If Gui_MsgBox("addons leftovers",, [Lang_Trans("m_addons_leftover"), Lang_Trans("m_addons_leftover", 2)],, ["yes", "no"])
				Run, explore add-ons\
			Return
		}

		folders := {}, game := (vars.poe_version ? 2 : 1)
		Loop, Files, add-ons\*, D
			folders[A_LoopFileName] := 1
		If InStr(Clipboard, "/tree/")
			dload := StrReplace(Clipboard, "/tree/", "/archive/refs/heads/") ".zip", info := StrReplace(StrReplace(Clipboard, "github.com", "raw.githubusercontent.com"), "/tree/", "/refs/heads/") "/info.json"
		Else dload := Clipboard "/archive/refs/heads/main.zip", info := StrReplace(Clipboard, "github.com", "raw.githubusercontent.com") "/refs/heads/main/info.json"

		Try info_json := HTTPtoVar(info)
		Catch
			error := 1

		If !error
			If !InStr(info_json, """classname"":")
				error := 2
			Else If !InStr(info_json, """poe" game """")
				error := 3
			Else Try info_json := json.load(info_json)

		If !error
			If Blank(info_json.name)
				error := 4
			Else If vars.addons.list.HasKey(info_json.name)
				error := 5

		If error
		{
			Gui_MsgBox("addons import fail",, Lang_Trans("m_addons_importfail", error),,, "Center")
			Return
		}
		UrlDownloadToFile, % dload, add-ons\addon.zip
		If ErrorLevel || !FileExist("add-ons\addon.zip")
			error := 1
		If !error
		{
			FileCopyDir, add-ons\addon.zip, add-ons, 1
			error := (ErrorLevel ? 6 : 0)
			FileDelete, add-ons\addon.zip
		}
		If !error
		{
			found := []
			Loop, Files, add-ons\*, D
				If !folders[A_LoopFileName]
				{
					found.Push(A_LoopFileName)
					Break
				}
			If (found.Count() > 1)
				For index, folder in found
					FileRemoveDir, % "add-ons\" folder, 1
			error := (!found.Count() ? 6 : (found.Count() > 1 ? 7 : 0))
		}
		If error
		{
			Gui_MsgBox("addons download fail",, Lang_Trans("m_addons_importfail", error),,, "Center")
			Return
		}

		FileMoveDir, % "add-ons\" found.1, % "add-ons\" info_json.name, R
		If ErrorLevel
		{
			FileRemoveDir, % "add-ons\" found.1, 1
			FileRemoveDir, % "add-ons\" info_json.name, 1
			Gui_MsgBox("addons download fail",, Lang_Trans("m_addons_importfail", 8),,, "Center")
			Return
		}
		Init_addons(), Settings_menu()
		;######################################################
		Case InStr(check, "enable_"):
		vars.addons.list[control].enabled_provisional := !vars.addons.list[control].enabled_provisional, toggle := (vars.addons.list[control].enabled != vars.addons.list[control].enabled_provisional ? "+" : "-")
		GuiControl, % "+c" (vars.addons.list[control].enabled_provisional ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % toggle "Hidden", % vars.hwnd.settings[check "_bar"]
		GuiControl, % toggle "Hidden", % vars.hwnd.settings["delete_" control "_bar"]
		GuiControl, % toggle "Hidden", % vars.hwnd.settings["info_" control "_bar"]
		GuiControl, % toggle "Hidden", % vars.hwnd.settings["settings_" control "_bar"]

		For key, val in vars.addons.list
			If (val.enabled != val.enabled_provisional)
				modified := 1

		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.restart
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.restart_bar
		;######################################################
		Case InStr(check, "delete_"):
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings[check "_progress"], "LButton")
		{
			If vars.addons.list[control].enabled
				vars.addons.list[control].deleted := 1
			Else
			{
				FileRemoveDir, % "add-ons\" control, 1
				vars.addons.list.Delete(control)
			}
			Settings_menu("addons", 1)
		}
		;######################################################
		Case InStr(check, "settings_"):
		Settings_menu("addons_" control)
		;######################################################
		Case InStr(check, "info_"):
		info := vars.addons.list[control].info
		For index, val in info.creators
			creators .= (creators ? ", " : "") . val.name
		text := LLK_StringCase(info.description) "`n`n" Lang_Trans("global_credits") . Lang_Trans("global_colon") "`n" creators
		LLK_ToolTip(text, 0,,, "addons_info",,,,, 1,, 1, settings.general.fWidth * 20)
		KeyWait, LButton
		LLK_Overlay(vars.hwnd.tooltip_addons_info, "destroy")
		;######################################################
		Default:
		LLK_ToolTip("no action")
	}
}

Settings_anoints()
{
	local
	global vars, settings, db

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight, fWidth := settings.general.fWidth
	enabled := settings.features.anoints

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_anoints2", " " Lang_Trans("global_enable") " ", "settings_anoints enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.anoints)

	If settings.features.anoints && vars.help.settings["recentchanges enchant finder"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges enchant finder",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Enchant-Finder"}

	If !enabled
		Return

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_anoints2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_anoints2", settings.anoints.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_anoints2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	If !IsObject(db.anoints)
		DB_Load("anoints")

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_databaseinfo") . Lang_Trans("global_colon")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_current") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0", " " vars.anoints.timestamp " ",,,,,, 0)

	Gui, %GUI%: Add, Pic, % "ys x+3 yp+1 w" fHeight - 4 " h-1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.reload
	Gui_Label(GUI, "xp-3 yp-1 w" fHeight " gSettings_anoints2",, "settings_anoints update|", "hwnd.settings.update", [0, slop, 0, slop],,, settings.general.cButtons2), vars.hwnd.help_tooltips["settings_anoints update"] := hwnd
}

Settings_anoints2(cHWND)
{
	local
	global vars, settings, db, json

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.anoints := !settings.features.anoints), % "ini" vars.poe_version "\config.ini", features, enable enchant finder
		Settings_menu("anoints")
	}
	Else If (check = "update")
	{
		If vars.settings.anoint_timestamp && (A_TickCount < vars.settings.anoint_timestamp + 60000)
		{
			LLK_ToolTip(Lang_Trans("global_updatewait"), 2,,,, "Yellow")
			Return
		}
		vars.settings.anoint_timestamp := A_TickCount
		Try file := HTTPtoVar("https://raw.githubusercontent.com/Lailloken/Exile-UI/refs/heads/" (settings.general.dev_env ? "dev" : "main") "/data/english/anoints" StrReplace(vars.poe_version, " ", "%20") ".json")

		If file
			Try database := json.load(file)
		If !IsObject(database)
		{
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "Red")
			Return
		}
		file_new := FileOpen("data\english\anoints" vars.poe_version ".json", "w", "UTF-8-RAW")
		file_new.Write(file "`r`n"), file_new.Close(), db.anoints := ""
		Settings_menu("anoints"), LLK_ToolTip(Lang_Trans("global_success"),,,,, "Lime")
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.anoints.fSize := settings.general.fSize
			Else settings.anoints.fSize += (control = "minus") ? -1 : 1, settings.anoints.fSize := (settings.anoints.fSize < 6) ? 6 : settings.anoints.fSize
			GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.anoints.fSize
			Sleep 150
		}
		IniWrite, % settings.anoints.fSize, % "ini" vars.poe_version "\anoints.ini", settings, font-size
		LLK_FontDimensions(settings.anoints.fSize, height, width), settings.anoints.fWidth := width, settings.anoints.fHeight := height
		If WinExist("ahk_id " vars.hwnd.anoints.main)
			Anoints()
	}
}

Settings_betrayal()
{
	local
	global vars, settings
	static fSize, wColumn, columns, columns2

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_betrayal2", " " Lang_Trans("global_enable") " ", "settings_betrayal enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.betrayal)

	If settings.features.betrayal && vars.help.settings["recentchanges betrayal-info"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges betrayal-info",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Betrayal-Info"}

	If !settings.features.betrayal
		Return

	Gui, %GUI%: Font, % "underline bold"
	Gui, %GUI%: Add, Text, % "Section xs y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, % "norm"

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_mode") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_betrayal2", " " Lang_Trans("global_league_normal") " ", "settings_betrayal mode", "hwnd.settings.ruthless0",,,, cButtons, [!settings.betrayal.ruthless, "White"])
	Gui_Label(GUI, "ys x+0 gSettings_betrayal2", " " Lang_Trans("global_league_ruthless") " ", "settings_betrayal mode|", "hwnd.settings.ruthless1", [0, slop, 0, slop],,, cButtons, [settings.betrayal.ruthless, "White"])

	Gui_Label(GUI, "ys gSettings_betrayal2", " " Lang_Trans("global_openfolder") " ", "settings_betrayal folder", "hwnd.settings.folder", slop,,, cButtons)

	Gui, %GUI%: Font, % "underline bold"
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " h" settings.general.fHeight " 0x200 BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, % "norm"

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_betrayal2", "–", "settings_font-size", "hwnd.settings.mFont",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_betrayal2", settings.betrayal.fSize, "settings_font-size|", "hwnd.settings.rFont",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_betrayal2", "+", "settings_font-size||", "hwnd.settings.pFont", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_color", 2,, 1) " ", "settings_betrayal colors",, [slop, 0, slop, 0])
	Loop 3
		Gui_Label(GUI, "ys x+0 gSettings_betrayal2 c" settings.betrayal.colors[A_Index], " t" A_Index " ", "settings_betrayal color" handle, "hwnd.settings.tier" A_Index, (A_Index = 3 ? [0, slop, 0, slop] : ""),,, cButtons)
		, handle .= "|"

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_databaseinfo") . Lang_Trans("global_colon")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_current") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0", " " vars.betrayal.timestamp " ",,,,,, 0)

	Gui, %GUI%: Add, Pic, % "ys x+3 yp+1 w" fHeight - 4 " h-1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.reload
	Gui_Label(GUI, "xp-3 yp-1 w" fHeight " gSettings_betrayal2",, "settings_betrayal update|", "hwnd.settings.update", [0, slop, 0, slop]), vars.hwnd.help_tooltips["settings_betrayal update"] := hwnd

	Gui, %GUI%: Font, % "underline bold"
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_betrayal_rewards")
	Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.help
	vars.hwnd.help_tooltips["settings_betrayal rewards"] := hwnd, wMembers := []
	Gui, %GUI%: Font, % "norm"

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize, wColumn := [], columns := [[], [], [], [], []], columns2 := [[], [], [], [], []], column := 1
		For key, member in vars.betrayal.members_localized
			columns[column].Push(Lang_Trans("betrayal_" key)), columns2[column].Push(member), column += (columns[column].Count() = 5 ? 1 : 0)
		For index, val in columns
			LLK_PanelDimensions(val, fSize, width, height), wColumn[index] := width
	}

	For outer, array in columns
		For inner, val in array
			style := (inner = 1 ? "Section " (outer = 1 ? "xs" : "ys") : "") . (inner != 1 ? "xs y+0" : "")
			, Gui_Label(GUI, style " w" wColumn[outer] " gSettings_betrayal2", " " val,, "hwnd.settings." columns2[outer][inner], (inner = 1 ? [slop, slop, 0, 0] : (inner = 5 || inner = array.Count() ? [0, 0, slop, slop] : "")),,, cButtons)
}

Settings_betrayal2(cHWND := "")
{
	local
	global vars, settings, json

	check := LLK_HasVal(vars.hwnd.settings, cHWND), divisions := {"t": "transportation", "f": "fortification", "r": "research", "i": "intervention"}
	If !InStr(check, "font") && !vars.betrayal.members.HasKey(check)
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.betrayal := !settings.features.betrayal), ini\config.ini, Features, enable betrayal-info
		Settings_menu("betrayal-info")
	}
	Else If InStr(check, "ruthless")
	{
		IniWrite, % (settings.betrayal.ruthless := SubStr(check, 0)), ini\betrayal info.ini, settings, ruthless
		Init_betrayal(), Settings_menu("betrayal-info")
	}
	Else If (check = "folder")
	{
		If FileExist("img\Recognition ("vars.client.h "p)\Betrayal\")
			Run, % "explore img\Recognition ("vars.client.h "p)\Betrayal\"
		Else LLK_ToolTip(Lang_Trans("cheat_filemissing"))
	}
	Else If InStr(check, "font")
	{
		While GetKeyState("LButton", "P")
		{
			If (SubStr(check, 1, 1) = "m") && (settings.betrayal.fSize > 6)
				settings.betrayal.fSize -= 1
			Else If (SubStr(check, 1, 1) = "r")
				settings.betrayal.fSize := settings.general.fSize
			Else If (SubStr(check, 1, 1) = "p")
				settings.betrayal.fSize += 1
			GuiControl, text, % vars.hwnd.settings.rFont, % settings.betrayal.fSize
			Sleep 150
		}
		IniWrite, % settings.betrayal.fSize, ini\betrayal info.ini, settings, font-size
		LLK_FontDimensions(settings.betrayal.fSize, height, width), settings.betrayal.fWidth := width, settings.betrayal.fHeight := height
	}
	Else If InStr(check, "tier")
	{
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings.betrayal.colors[StrReplace(check, "tier")])
		If (vars.system.click = 1) && Blank(picked_rgb)
			Return
		Else color := (vars.system.click = 2) ? settings.betrayal.dColors[StrReplace(check, "tier")] : picked_rgb
		GuiControl, +c%color%, % cHWND
		GuiControl, movedraw, % cHWND
		IniWrite, % color, ini\betrayal info.ini, settings, % "rank "StrReplace(check, "tier") " color"
		settings.betrayal.colors[StrReplace(check, "tier")] := color
	}
	Else If vars.betrayal.members.HasKey(check)
	{
		Betrayal_Info(check)
		KeyWait, LButton
		vars.hwnd.betrayal_info.active := "", LLK_Overlay(vars.hwnd.betrayal_info.main, "destroy")
	}
	Else If (check = "update")
	{
		If vars.settings.betrayal_timestamp && (A_TickCount < vars.settings.betrayal_timestamp + 60000)
		{
			LLK_ToolTip(Lang_Trans("global_updatewait"), 2,,,, "Yellow")
			Return
		}
		vars.settings.betrayal_timestamp := A_TickCount
		Try file := HTTPtoVar("https://raw.githubusercontent.com/Lailloken/Exile-UI/refs/heads/" (settings.general.dev_env ? "dev" : "main") "/data/english/Betrayal.json")

		If file
			Try database := json.load(file)
		If !IsObject(database)
		{
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "Red")
			Return
		}
		file_new := FileOpen("data\english\Betrayal.json", "w", "UTF-8-RAW")
		file_new.Write(file "`r`n"), file_new.Close()
		Init_betrayal()
		Settings_menu("betrayal-info"), LLK_ToolTip(Lang_Trans("global_success"),,,,, "Lime")
	}
	Else LLK_ToolTip("no action")
}

Settings_cheatsheets()
{
	local
	global vars, settings
	static fSize, wDDL, wAlt

	GUI := "settings_menu" vars.settings.GUI_toggle, Init_cheatsheets(), x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, ySelection := vars.settings.ySelection
	fHeight := settings.general.fHeight, fWidth := settings.general.fWidth

	Gui_Label(GUI, "Section x" x_anchor " y" ySelection " gSettings_cheatsheets2", " " Lang_Trans("global_enable") " ", "settings_cheatsheets enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.cheatsheets)
	
	If settings.features.cheatsheets && vars.help.settings["recentchanges cheat-sheets"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges cheat-sheets",, 1)
	
	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons)
	vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Cheat-sheet-Overlay-Toolkit"}

	If !settings.features.cheatsheets
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_cheat_images"), Lang_Trans("m_cheat_app"), Lang_Trans("m_cheat_advanced")], fSize, wDDL, hDDL)
		LLK_PanelDimensions([Lang_Trans("global_alt"), Lang_Trans("global_ctrl")], settings.general.fSize, wAlt, hAlt)
	}

	Gui, %GUI%: Font, % "underline bold"
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_cheat_hotkeys")
	Gui, %GUI%: Font, % "norm"

	Gui_Label(GUI, "Section xs", " " Lang_Trans("m_cheat_modifier",,, 1) " ",,, [slop, 0, slop, 0])
	For index, val in ["ctrl", "alt"]
		Gui_Label(GUI, "ys x+0 w" wAlt " Center gSettings_cheatsheets2", Lang_Trans("global_" val), "settings_cheatsheets modifier-key" handle, "hwnd.settings.modifier_" val, (index = 1 ? 0 : [0, slop, 0, slop]),,, cButtons, [(settings.cheatsheets.modifier = val), "White"])
		, handle .= "|"

	If vars.cheatsheets.count_advanced
	{
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "xs Section BackgroundTrans y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui") " " Lang_Trans("m_cheat_advance")
		Gui, %GUI%: Font, norm

		Loop 4
			style := (A_Index = 1) ? "xs Section" : "ys x+"settings.general.fWidth/4, handle1 .= "|"
			, Gui_Label(GUI, style " gSettings_cheatsheets2 c" settings.cheatsheets.colors[A_Index], " " Lang_Trans("global_color") " " A_Index " ", "settings_cheatsheets color" handle1, "hwnd.settings.color" A_Index, slop,,, cButtons)

		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_cheatsheets2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_cheatsheets2", settings.cheatsheets.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_cheatsheets2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_cheat_create")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_type",,, 1) " ",,, [slop, 0, slop, 0])
	Gui, %GUI%: Font, % "s" settings.general.fSize

	DDL := [Lang_Trans("m_cheat_images"), Lang_Trans("m_cheat_app"), Lang_Trans("m_cheat_advanced")]
	Gui_Label(GUI, "ys x+0 w" wDDL " Center gSettings_cheatsheets2", DDL.1, "settings_cheatsheets types", "hwnd.settings.type", [0, slop, 0, slop],,, cButtons)
	vars.ddl.cheatsheet_type := {"cHWND": vars.hwnd.settings.type, "current": Lang_Trans("m_cheat_images"), "list": DDL.Clone(), "fSize": fSize, "color": cButtons}
	Gui, %GUI%: Add, Button, % "Hidden xp yp wp hp Default HWNDhwnd2 gSettings_cheatsheets2", ok
	vars.hwnd.settings.add := hwnd2
	Gui, %GUI%: Font, % "s"settings.general.fSize

	Gui_Label(GUI, "ys", " " Lang_Trans("global_name",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" 12*fWidth,, "settings_cheatsheets name",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd",
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.name := hwnd, Gui_AddTooltip(hwnd, "settings_cheatsheets name")

	For index, object in vars.cheatsheets.samples
	{
		name := SubStr(object.folder, InStr(object.folder, "]") + 2)
		If vars.cheatsheets.list[name] && (object.version = vars.cheatsheets.list[name].version)
			Continue
		If !valid_samples
		{
			LLK_PanelDimensions([Lang_Trans("global_update"), Lang_Trans("global_enable")], settings.general.fSize, wSample, hSample)
			Gui, %GUI%: Font, bold underline
			Gui, %GUI%: Add, Text, % "Section xs BackgroundTrans y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_cheat_samples")
			Gui, %GUI%: Font, norm
			valid_samples := 1
		}
		Gui_Label(GUI, "Section xs w" wSample " Center gSettings_cheatsheets2", Lang_Trans("global_" (vars.cheatsheets.list[name] ? "update" : "enable"))
			, "settings_cheatsheets samples " (vars.cheatsheets.list[name] ? "update" : "get") handle_samples, "hwnd.settings.sampleget_" index, slop,,, cButtons, [vars.cheatsheets.list[name], "White"])
		Gui, %GUI%: Add, Text, % "ys BackgroundTrans", % name
		handle_samples .= "|"
	}

	LLK_PanelDimensions(vars.cheatsheets.list, settings.general.fSize, wList, hList,,,,, 1), handle := ""
	For cheatsheet, val in vars.cheatsheets.list
	{
		If (A_Index = 1)
		{
			Gui, %GUI%: Font, bold underline
			Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_cheat_list")
			Gui, %GUI%: Font, % "norm"
		}
		Gui_Label(GUI, "Section xs w" wList " gSettings_cheatsheets2", " " cheatsheet, "settings_cheatsheets toggle" handle, "hwnd.settings.enable_" cheatsheet, [slop, 0, slop, 0],,, cButtons, val.enable)

		If !IsNumber(val.enable)
			vars.cheatsheets.list[cheatsheet].enable := LLK_IniRead("cheat-sheets" vars.poe_version "\" cheatsheet "\info.ini", "general", "enable", 1), val := vars.cheatsheets.list[cheatsheet]

		color := (!vars.cheatsheets.list[cheatsheet].enable ? " c" settings.general.cDisabled : (!FileExist("cheat-sheets" vars.poe_version "\" cheatsheet "\[check].*") ? " cRed" : ""))
		Gui_Label(GUI, "ys x+0 gSettings_cheatsheets2" color, " " Lang_Trans("global_calibrate") " ", (val.enable ? "settings_cheatsheets calibrate" handle : ""), "hwnd.settings.calibrate_" cheatsheet,,,, cButtons)

		color := (!vars.cheatsheets.list[cheatsheet].enable ? " c" settings.general.cDisabled : (!vars.cheatsheets.list[cheatsheet].x1 ? " cRed" : ""))
		Gui_Label(GUI, "ys x+0 gSettings_cheatsheets2" color, " " Lang_Trans("global_test") " ", (val.enable ? "settings_cheatsheets test" handle : ""), "hwnd.settings.test_" cheatsheet,,,, cButtons)

		Gui_Label(GUI, "ys x+0 gSettings_cheatsheets2", " " Lang_Trans("global_edit") " ", "settings_cheatsheets edit" handle, "hwnd.settings.edit_" cheatsheet,,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_cheatsheets2", "x", "settings_cheatsheets info" handle, "hwnd.settings.delete_" cheatsheet,,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_cheatsheets2", "?", "settings_cheatsheets info" handle, "hwnd.settings.info_" cheatsheet, [0, slop, 0, slop],,, cButtons), handle .= "|"
	}
}

Settings_cheatsheets2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegexMatch(check, "(font|delete|info)_")
	{
		KeyWait, LButton
		KeyWait, RButton
		KeyWait, ENTER
	}

	If (check = "enable") ;toggling the feature on/off
	{
		IniWrite, % (settings.features.cheatsheets :=  !settings.features.cheatsheets), % "ini" vars.poe_version "\config.ini", features, enable cheat-sheets
		If !settings.features.cheatsheets
			LLK_Overlay(vars.hwnd.cheatsheet.main, "destroy"), LLK_Overlay(vars.hwnd.cheatsheet_menu.main, "destroy")
		Settings_menu("cheat-sheets")
	}
	Else If (check = "add") ;adding a new sheet
		Cheatsheet_Add(LLK_ControlGet(vars.hwnd.settings.name), LLK_ControlGet(vars.hwnd.settings.type))
	Else If (check = "type")
	{
		If Blank(input := Gui_DropDownList(vars.ddl.cheatsheet_type, LLK_WinGetPos(cHWND, "array"), "Center",, "Center"))
			Return
		vars.ddl.cheatsheet_type.current := input
	}
	Else If (check = "quick") ;toggling the quick-access feature
	{
		settings.cheatsheets.quick := LLK_ControlGet(cHWND)
		IniWrite, % settings.cheatsheets.quick, % "ini" vars.poe_version "\cheat-sheets.ini", settings, quick access
	}
	Else If InStr(check, "modifier_") ;setting the omni-key modifier
	{
		If (settings.cheatsheets.modifier = control)
			Return
		settings.cheatsheets.modifier := control
		IniWrite, % control, % "ini" vars.poe_version "\cheat-sheets.ini", settings, modifier-key
		GuiControl, % "+cLime", % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % "+cWhite", % vars.hwnd.settings["modifier_" (control = "alt" ? "ctrl" : "alt")]
		GuiControl, % "movedraw", % vars.hwnd.settings["modifier_" (control = "alt" ? "ctrl" : "alt")]
	}
	Else If InStr(check, "color") ;applying a text-color
	{
		control := StrReplace(check, "color")
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings.cheatsheets.colors[control])
		If (vars.system.click = 1) && Blank(picked_rgb)
			Return
		Else color := (vars.system.click = 2) ? settings.cheatsheets.dColors[control] : picked_rgb
		GuiControl, +c%color%, % cHWND
		GuiControl, movedraw, % cHWND
		IniWrite, % color, % "ini" vars.poe_version "\cheat-sheets.ini", UI, % "rank "control " color"
		settings.cheatsheets.colors[control] := color
	}
	Else If InStr(check, "font_") ;resizing the font
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "minus") && (settings.cheatsheets.fSize > 6)
				settings.cheatsheets.fSize -= 1
			Else If (control = "reset")
				settings.cheatsheets.fSize := settings.general.fSize
			Else If (control = "plus")
				settings.cheatsheets.fSize += 1
			GuiControl, text, % vars.hwnd.settings.font_reset, % settings.cheatsheets.fSize
			Sleep 150
		}
		IniWrite, % settings.cheatsheets.fSize, % "ini" vars.poe_version "\cheat-sheets.ini", settings, font-size
		LLK_FontDimensions(settings.cheatsheets.fSize, font_width, font_height), settings.cheatsheets.fWidth := font_width, settings.cheatsheets.fHeight := font_height
		LLK_ToolTip("sample text:`nle toucan has arrived", 2, vars.general.xMouse, vars.general.yMouse,,, settings.cheatsheets.fSize, "center")
	}
	Else If InStr(check, "sampleget_")
	{
		KeyWait, LButton
		folder := vars.cheatsheets.samples[control].folder, name := SubStr(folder, InStr(folder, "]") + 2)
		If !vars.cheatsheets.list[name]
			FileCopyDir, % folder, % "cheat-sheets" vars.poe_version "\" name
		Else
		{
			Loop, Files, % folder "\*"
				If (A_LoopFileName != "info.ini")
					FileCopy, % A_LoopFilePath, % "cheat-sheets" vars.poe_version "\" name "\", 1
			ini := IniBatchRead(folder "\info.ini"), vars.cheatsheets.list[name].version := ini.general.version
			IniWrite, % ini.general.version, % "cheat-sheets" vars.poe_version "\" name "\info.ini", general, version
		}
		Settings_menu("cheat-sheets")
	}
	Else If InStr(check, "calibrate_") ;clicking calibrate
	{
		pBitmap := Screenchecks_ImageRecalibrate()
		If (pBitmap > 0)
		{
			If vars.pics.cheatsheets_checks[control " [check].bmp"]
				DeleteObject(vars.pics.cheatsheets_checks[control " [check].bmp"])
			vars.pics.cheatsheets_checks[control " [check].bmp"] := Gdip_CreateHBITMAPFromBitmap(pBitmap, 0)
			Gdip_SaveBitmapToFile(pBitmap, "cheat-sheets" vars.poe_version "\" control "\[check].bmp", 100)
			Gdip_DisposeImage(pBitmap)
			IniDelete, % "cheat-sheets" vars.poe_version "\" control "\info.ini", image search
			Settings_menu("cheat-sheets")
		}
	}
	Else If InStr(check, "test_")
	{
		If Cheatsheet_Search(control)
		{
			;Settings_menu("cheat-sheets")
			GuiControl, +cWhite, % vars.hwnd.settings["test_"control]
			GuiControl, movedraw, % vars.hwnd.settings["test_"control]
			Init_cheatsheets()
			LLK_ToolTip(Lang_Trans("global_positive"),,,,, "Lime")
		}
	}
	Else If InStr(check, "info_")
		Cheatsheet_Info(control)
	Else If InStr(check, "edit_")
		Cheatsheet_Menu(control)
	Else If InStr(check, "delete_")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings["delbar_"control], "LButton", cHWND,, 500, "Red", vars.settings.cButtons)
		{
			FileRemoveDir, % "cheat-sheets" vars.poe_version "\" control "\", 1
			For key, hbm in vars.pics.cheatsheets_checks
				If InStr(key, control " [")
					DeleteObject(hbm), vars.pics.cheatsheets_checks.Delete(key)
			Settings_menu("cheat-sheets")
		}
		Else Return
	}
	Else If InStr(check, "enable_")
	{
		IniWrite, % (vars.cheatsheets.list[control].enable := !vars.cheatsheets.list[control].enable), % "cheat-sheets" vars.poe_version "\" control "\info.ini", general, enable
		Settings_menu("cheat-sheets")
	}
	Else LLK_ToolTip("no action")
}

Settings_client()
{
	local
	global vars, settings
	static fSize, wDock, wDock2, wResolution, wPosition, wFiller, wTaskbar, wSplit, wLanguage, wWindow

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, vars.settings.borderless_provisional := vars.client.borderless, vars.settings.blackbars_provisional := settings.general.blackbars
	cButtons := settings.general.cButtons, slop := settings.general.slop, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight, radius := settings.general.radius, xMargin := vars.settings.xMargin
	fullscreen := vars.client.fullscreen

	If (changes := vars.help.settings["recentchanges game-client"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges game-client",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki && setup guide ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki"}

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_general_resolution", 2,, 1), (fullscreen = "false" ? Lang_Trans("m_general_borderless", 2) : "")], fSize, wResolution, hResolution)
		LLK_PanelDimensions([Lang_Trans("m_general_position"),,, 1], fSize, wPosition, hPosition)
		LLK_PanelDimensions([Lang_Trans("m_general_posleft"), Lang_Trans("m_general_poscenter"), Lang_Trans("m_general_posright")], fSize, wDock, hDock)
		LLK_PanelDimensions([Lang_Trans("m_general_postop"), Lang_Trans("m_general_poscenter"), Lang_Trans("m_general_posbottom"), Lang_Trans("m_general_postaskbar")], fSize, wDock2, hDock2)
		LLK_PanelDimensions([Lang_Trans("m_general_screenfiller")], fSize, wFiller, hFiller)
		LLK_PanelDimensions([Lang_Trans("m_general_postaskbar")], fSize, wTaskbar, hTaskbar)
		LLK_PanelDimensions([Lang_Trans("m_general_screenfiller", 2)], fSize, wSplit, hSplit)
		LLK_PanelDimensions([" " Lang_Trans("m_general_language", 2,, 1), " " Lang_Trans("m_general_display", 1,, 1)], fSize, wLanguage, hLanguage,,, 0)
		LLK_PanelDimensions([(settings.general.lang_client = "unknown" ? settings.general.lang_client0 " (" Lang_Trans("m_general_language", 3) ")" : settings.general.lang_client), Lang_Trans("m_general_display", (fullscreen = "true") ? 2 : !vars.client.borderless ? 3 : 4)], fSize, wWindow, hWindow)

		If (wResolution < settings.general.fWidth * 8)
			wResolution := settings.general.fWidth * 8
		Else While Mod(wResolution, 2)
			wResolution += 1

		If (wPosition < wDock + wDock2)
			wPosition := wDock + wDock2
		Else
		{
			wDock := wDock2 := Max(wDock, wDock2)
			While Mod(wPosition, 2) || (wPosition < wDock * 2)
				wPosition += 1
			While (wDock * 2 < wPosition)
				wDock := wDock2 := wDock + 1
		}
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_general_client", 2)
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys cLime", " path of exile " (vars.poe_version ? 2 : 1) " ",,, slop)
	If vars.client.stream
		Return
	Gui_Label(GUI, "Section xs w" wLanguage, " " Lang_Trans("m_general_language", 2,, 1),,, [slop, 0, 0, 0]), lang := settings.general.lang_client
	Gui_Label(GUI, "ys x+0 w" wWindow " c" (lang = "unknown" ? "Red" : "Lime"), " " (lang = "unknown" ? settings.general.lang_client0 " (" Lang_Trans("m_general_language", 3) ")" : lang), (!InStr("unknown,english", lang) ? "settings_lang contributors" : (lang = "unknown" ? "settings_lang unknown" : "")),, [0, slop, 0, 0],,, 0)

	Gui_Label(GUI, "Section xs y+0 w" wLanguage, " " Lang_Trans("m_general_display", 1,, 1),,, [0, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wWindow " cLime", " " Lang_Trans("m_general_display", (fullscreen = "true") ? 2 : !vars.client.borderless ? 3 : 4),,, [0, 0, 0, slop],,, 0)

	If !vars.log.latest_location
	{
		Gui_Label(GUI, "Section xs", " " Lang_Trans("m_general_logfile",,, 1) " ",,, [slop, 0, slop, 0])
		red := Min(255, Max(0, vars.log.file_size - 100)), green := 255 - red, rgb := (red < 10 ? "0" : "") . Format("{:X}", red) . (green < 10 ? "0" : "") . Format("{:X}", green) "00"
		Gui_Label(GUI, "ys x+0 c" rgb, " " vars.log.file_size " mb / " vars.log.access_time " ms ", "settings_logfile")
		Gui_Label(GUI, "ys x+0 gSettings_client2", " " Lang_Trans("global_folder") " ", "settings_logfolder", "hwnd.settings.logfolder", [0, slop, 0, slop],,, cButtons)
	}

	If !vars.general.safe_mode
	{
		Gui_Label(GUI, "Section xs", " " Lang_Trans("m_general_input", 2,, 1) " ",,, [slop, 0, slop, 0])
		For index, val in ["keyboard", "controller"]
			Gui_Label(GUI, "ys x+0 gSettings_client2", " " Lang_Trans("global_" val) " ", "settings_input method " index, "hwnd.settings.inputmethod_" index, (index = 2 ? [0, slop, 0, slop] : ""),,, cButtons, [(settings.general.input_method = index), "White"])
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_general_client")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Hidden ys cRed gSettings_client2", " " Lang_Trans("global_restart", 2) " ",, ["hwnd.settings.apply", "_bar"], slop,, "push FF0000", cButtons)
	Gui, %GUI%: Add, Text, % "yp x+0 w1 hp BackgroundTrans"

	Gui_Label(GUI, "Section xs w" wResolution " Center", Lang_Trans("m_general_resolution", 2,, 1), "settings_force resolution",, [slop, (slop && fullscreen != "true"), 0, 0])
	If (fullscreen = "true")
		Gui_Label(GUI, "xp y+0 w" wResolution/2 " Center", vars.monitor.w, "settings_force resolution|", "hwnd.settings.custom_width", [0, 0, slop, 0],,, 0)
	Else
	{
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui_Label(GUI, "xp y+0 w" wResolution/2 " h" settings.general.fHeight - 2,, "settings_force resolution|",, [0, 0, slop, 0],,, "0x50" cButtons)
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Limit4 Number Center Border cBlack gSettings_client2 HWNDhwnd", % vars.client.w0
		vars.hwnd.settings.custom_width := hwnd, Gui_AddTooltip(hwnd, "settings_force resolution|")
		Gui, %GUI%: Font, % "s" settings.general.fSize
	}

	If vars.general.safe_mode
		vars.general.available_resolutions := StrReplace(vars.general.available_resolutions, vars.monitor.h "|")
	Gui_Label(GUI, "x+0 yp wp h" settings.general.fHeight - 2 " Center gSettings_client2", vars.client.h, "settings_force resolution||", "hwnd.settings.custom_resolution", [0, 0, 0, (slop && fullscreen != "true")],,, cButtons)
	vars.ddl.custom_resolution := {"cHWND": vars.hwnd.settings.custom_resolution, "current": vars.client.h, "list": StrSplit(Trim(vars.general.available_resolutions, "|"), "|", " "), "fSize": fSize, "color": cButtons}

	If (fullscreen = "true")
		Gui_Label(GUI, "ys x+0 w" fWidth * (StrLen(Lang_Trans("global_reset", 2)) + 1) " h" 2*fHeight - 2 " Center 0x200 gSettings_client2", Lang_Trans("global_reset", 2), "settings_reset resolution", "hwnd.settings.reset_resolution", [0, slop, 0, slop], radius,, cButtons)
	Else Gui_Label(GUI, "xs w" wResolution " Center gSettings_client2", Lang_Trans("m_general_borderless", 2), "settings_window borders", "hwnd.settings.remove_borders", slop,,, cButtons, vars.client.borderless)

	If vars.general.safe_mode
		Return

	WinGetPos,,, wCheck, hCheck, ahk_group poe_window
	If (wCheck < vars.monitor.w || hCheck < vars.monitor.h)
	{
		Gui_Label(GUI, "Section ys" (fullscreen = "true" ? " x+" xMargin - Max(vars.settings.line1, 6) : "") " w" wPosition " Center", Lang_Trans("m_general_position",,, 1),,, [slop, slop, 0, 0])
		If (wCheck < vars.monitor.w)
		{
			DDL := []
			For index, val in ["left", "center", "right"]
				DDL.Push(Lang_Trans("m_general_pos" val))
			Gui_Label(GUI, "xp y+0 w" wDock " Center gSettings_client2", DDL[vars.client.docked], "settings_window position", "hwnd.settings.dock", [0, 0, slop, 0],,, cButtons)
			vars.ddl.dock := {"cHWND": vars.hwnd.settings.dock, "current": DDL[vars.client.docked], "list": DDL.Clone(), "fSize": fSize, "color": cButtons}
		}
		Else Gui_Label(GUI, "xp y+0 w" wDock " Center", Lang_Trans("m_general_poscenter"), "settings_window position",, [0, 0, slop, 0],,, 0)

		If (hCheck < vars.monitor.h)
		{
			DDL := []
			For index, val in ["top", "center", "bottom", "taskbar"]
				DDL.Push(Lang_Trans("m_general_pos" val))
			Gui_Label(GUI, "x+0 yp w" wDock2 " Center gSettings_client2", DDL[vars.client.docked2], "settings_window position|", "hwnd.settings.dock2", [0, 0, 0, slop],,, cButtons)
			vars.ddl.dock2 := {"cHWND": vars.hwnd.settings.dock2, "current": DDL[vars.client.docked2], "list": DDL.Clone(), "fSize": fSize, "color": cButtons}
		}
		Else Gui_Label(GUI, "x+0 yp w" wDock2 " Center", Lang_Trans("m_general_poscenter"), "settings_window position|",, [0, 0, 0, slop],,, 0)
	}

	If settings.general.FillerAvailable
	{
		width := (settings.general.ClientFillerTaskbar && (vars.client.w < vars.monitor.w) ? Max(wFiller, wTaskbar + wSplit) : Max(wFiller, wTaskbar)), ClientFiller := settings.general.ClientFiller
		taskbar := settings.general.ClientFillerTaskbar, split := settings.general.ClientFillerSplit
		Gui_Label(GUI, "Section xs w" width " Center gSettings_client2", Lang_Trans("m_general_screenfiller"), "settings_client filler", "hwnd.settings.ClientFiller", (!ClientFiller ? slop : [slop, slop, 0, 0]),,, cButtons, ClientFiller)

		width := (taskbar && (vars.client.w < vars.monitor.w) ? "wp-" wSplit : "wp")
		Gui_Label(GUI, (ClientFiller ? "" : "Hidden ") "xp y+0 " width " Center gSettings_client2", Lang_Trans("m_general_postaskbar"), "settings_client filler taskbar", "hwnd.settings.ClientFillerTaskbar", [0, 0, slop, (slop && (!taskbar || vars.client.w >= vars.monitor.w))],,, cButtons, taskbar)

		If taskbar && (vars.client.w < vars.monitor.w)
			Gui_Label(GUI, "x+0 yp w" wSplit " Center gSettings_client2", Lang_Trans("m_general_screenfiller", 2), "settings_client filler split", "hwnd.settings.ClientFillerSplit", [0, 0, 0, slop],,, cButtons, split)
	}

	If (vars.client.h0 / vars.client.w0 < (5/12))
	{
		settings.general.blackbars := LLK_IniRead("ini" vars.poe_version "\config.ini", "Settings", "black-bar compensation", 0)
		Gui_Label(GUI, "Section xs Center gSettings_client2", " " Lang_Trans("m_general_ultrawidebars") " ", "settings_black bars", "hwnd.settings.blackbars", slop,,, cButtons, vars.settings.blackbars_provisional)
	}
}

Settings_client2(cHWND := "")
{
	local
	global vars, settings
	static char_wait

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1), update := vars.update
	If !InStr(check, "reset_resolution")
		KeyWait, LButton

	Switch
	{
		Case (check = "logfolder"):
		Run, % "explore " SubStr(vars.log.file_location, 1, InStr(vars.log.file_location, "\",, 0) - 1)

		Case InStr(check, "inputmethod_"):
		IniWrite, % (settings.general.input_method := control), % "ini" vars.poe_version "\config.ini", settings, input method
		GuiControl, +cLime, % cHWND
		GuiControl, movedraw, % cHWND
		GuiControl, +cWhite, % vars.hwnd.settings["inputmethod_" (control = 1 ? 2 : 1)]
		GuiControl, movedraw, % vars.hwnd.settings["inputmethod_" (control = 1 ? 2 : 1)]
		index := LLK_HasVal(vars.imagesearch.search, "runeshaping", 1)
		If !Blank(index)
		{
			If (settings.general.input_method = 2)
				vars.imagesearch.search[index] := "runeshaping2"
			Else vars.imagesearch.search[index] := "runeshaping"
			Settings_menu()
		}

		Case (check = "apply"):
		width := (LLK_ControlGet(vars.hwnd.settings.custom_width) > vars.monitor.w) ? vars.monitor.w : LLK_ControlGet(vars.hwnd.settings.custom_width)
		height := LLK_ControlGet(vars.hwnd.settings.custom_resolution)
		If !IsNumber(height) || !IsNumber(width)
		{
			LLK_ToolTip(Lang_Trans("global_errorname", 2),,,,, "red")
			Return
		}
		horizontal := [], vertical := []
		For index, val in ["left", "center", "right"]
			horizontal.Push(Lang_Trans("m_general_pos" val))
		For index, val in ["top", "center", "bottom", "taskbar"]
			vertical.Push(Lang_Trans("m_general_pos" val))
		horizontal := LLK_HasVal(horizontal, LLK_ControlGet(vars.hwnd.settings.dock)), vertical := LLK_HasVal(vertical, LLK_ControlGet(vars.hwnd.settings.dock2))
		IniWrite, % (IsNumber(horizontal) ? horizontal : 2), % "ini" vars.poe_version "\config.ini", Settings, window-position
		IniWrite, % (IsNumber(vertical) ? vertical : 1), % "ini" vars.poe_version "\config.ini", Settings, window-position vertical
		IniWrite, % height, % "ini" vars.poe_version "\config.ini", Settings, custom-resolution
		IniWrite, % width, % "ini" vars.poe_version "\config.ini", Settings, custom-width
		IniWrite, % vars.settings.borderless_provisional, % "ini" vars.poe_version "\config.ini", settings, remove window-borders
		IniWrite, % vars.settings.blackbars_provisional, % "ini" vars.poe_version "\config.ini", Settings, black-bar compensation
		IniWrite, % vars.settings.active, % "ini" vars.poe_version "\config.ini", Versions, reload settings
		Reload
		ExitApp

		Case (check = "blackbars"):
		vars.settings.blackbars_provisional := !vars.settings.blackbars_provisional
		GuiControl, % "+c" (vars.settings.blackbars_provisional ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, -Hidden, % vars.hwnd.settings.apply
		GuiControl, -Hidden, % vars.hwnd.settings.apply_bar

		Case RegexMatch(check, "i)custom_(width|resolution)|dock2{0,1}$"):
		If InStr("custom_resolution,dock2", check)
			If Blank(input := Gui_DropDownList(vars.ddl[check], LLK_WinGetPos(cHWND, "array"), "Center"))
				Return
		GuiControl, -Hidden, % vars.hwnd.settings.apply
		GuiControl, -Hidden, % vars.hwnd.settings.apply_bar

		Case (check = "reset_resolution"):
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.reset_resolution_bar, "LButton")
		{
			IniWrite, % vars.monitor.h, % "ini" vars.poe_version "\config.ini", Settings, custom-resolution
			IniWrite, % vars.monitor.w, % "ini" vars.poe_version "\config.ini", Settings, custom-width
			IniWrite, % vars.settings.active, % "ini" vars.poe_version "\config.ini", Versions, reload settings
			Reload
			ExitApp
		}

		Case (check = "remove_borders"):
		state := (vars.settings.borderless_provisional := !vars.settings.borderless_provisional), ddl_state := LLK_ControlGet(vars.hwnd.settings.custom_resolution), ddl := []
		For key in vars.general.supported_resolutions
			If state && (key <= vars.monitor.h) || !state && (key < vars.monitor.h)
				ddl.InsertAt(1, key)
		If !LLK_HasVal(ddl, ddl_state)
			ddl_state := ddl.1
		vars.ddl.custom_resolution.list := ddl.Clone()
		GuiControl, Text, % vars.hwnd.settings.custom_resolution, % ddl_state
		GuiControl, -Hidden, % vars.hwnd.settings.apply
		GuiControl, -Hidden, % vars.hwnd.settings.apply_bar
		GuiControl, % "+c" (state ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND

		Case (check = "ClientFiller"):
		IniWrite, % (settings.general.ClientFiller := !settings.general.ClientFiller), % "ini" vars.poe_version "\config.ini", Settings, client background filler
		If !settings.general.ClientFiller
		{
			Gui, ClientFiller: Destroy
			IniWrite, % (settings.general.ClientFillerTaskbar := 0), % "ini" vars.poe_version "\config.ini", Settings, cover taskbar
			IniWrite, % (settings.general.ClientFillerSplit := 0), % "ini" vars.poe_version "\config.ini", Settings, split-screen mode
		}
		Else
		{
			Gui_ClientFiller()
			WinActivate, % "ahk_id " vars.hwnd.poe_client
		}
		Settings_menu("client")

		Case (check = "ClientFillerTaskbar"):
		IniWrite, % (settings.general.ClientFillerTaskbar := !settings.general.ClientFillerTaskbar), % "ini" vars.poe_version "\config.ini", Settings, cover taskbar
		If !settings.general.ClientFillerTaskbar
			IniWrite, % (settings.general.ClientFillerSplit := 0), % "ini" vars.poe_version "\config.ini", Settings, split-screen mode
		Gui_ClientFiller()
		WinActivate, % "ahk_id " vars.hwnd.poe_client
		Settings_menu("client")

		Case (check = "ClientFillerSplit"):
		IniWrite, % (settings.general.ClientFillerSplit := !settings.general.ClientFillersplit), % "ini" vars.poe_version "\config.ini", Settings, split-screen mode
		GuiControl, % "+c" (settings.general.ClientFillerSplit ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		Gui_ClientFiller()
		WinActivate, % "ahk_id " vars.hwnd.poe_client

		Case !Blank(check):
		LLK_ToolTip("no action")
	}
}

Settings_cloneframes()
{
	local
	global vars, settings
	static fSize, wDDL, wCoords

	Init_cloneframes()
	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, xMargin := settings.general.fWidth * 0.75, slop := settings.general.slop, cButtons := settings.general.cButtons
	fWidth := settings.general.fWidth, fHeight := settings.general.fHeight, xMax := x_anchor + vars.settings.min_width * fWidth

	If (changes := vars.help.settings["recentchanges clone-frames"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges clone-frames",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Clone-frames"}

	If vars.general.MultiThreading && (vars.cloneframes.list.Count() > 1)
	{
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_clone_performance")
		Gui, %GUI%: Font, norm

		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_active",,, 1) " ",,, [slop, 0, slop, 0])
		For index, val in ["low", "normal", "high", "max"]
			label := (index = 3 ? 20 : (index = 4 ? 30 : index * 5)), corners := (index = 4 ? [0, slop, 0, slop] : 0), handle .= "|"
			, Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_cloneframes2", label, "settings_cloneframes performance" handle, "hwnd.settings.performance_" index, corners,,, cButtons, [(index = settings.cloneframes.speed), "White"])

		Gui_Label(GUI, "ys", " " Lang_Trans("m_clone_performance", 2,, 1) " ",,, [slop, 0, slop, 0])
		hwnd := Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center", 100,, "hwnd.settings.fps", [0, slop, 0, slop],,, 0)
		cPos := LLK_ControlGetPos(hwnd.back), xMax := Max(xMax, cPos.xMax)
	}

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_inventory"), Lang_Trans("m_screen_gamescreen")], fSize, wHeaders, hHeaders,,, 0)
		LLK_PanelDimensions([Lang_Trans("global_ignore"), Lang_Trans("global_hide"), Lang_Trans("global_show")], fSize - 2, wDDL, hDDL)
		LLK_PanelDimensions([Lang_Trans("global_coordinates",,, 1), Lang_Trans("global_width") "/" Lang_Trans("global_height")], settings.general.fSize, wCoords, hCoords)
		wDDL := Max(wDDL, wHeaders)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section HWNDhwnd y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_clone_list")
	Gui, %GUI%: Font, norm
	ControlGetPos, xHeader, yHeader, wHeader, hHeader,, % "ahk_id " hwnd

	hwnd := Gui_Label(GUI, "ys", " " Lang_Trans("global_new",,, 1) " ",,, [slop, 0, slop, 0]), addPos := LLK_ControlGetPos(hwnd.back)
	Gui_Label(GUI, "ys x+0 w" xMax - x_anchor - (addPos.x - x_anchor + addPos.w),, "settings_cloneframes new",, [0, slop, 0, slop],,, "0x50" cButtons)

	Gui, %GUI%: Font, % "norm s"settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd"
	Gui, %GUI%: Add, Button, % "xp yp wp hp Hidden Default gSettings_cloneframes2 HWNDhwnd1", % "ok"
	vars.hwnd.settings.name := hwnd, vars.hwnd.settings.add := hwnd1, Gui_AddTooltip(hwnd, "settings_cloneframes new")
	Gui, %GUI%: Font, % "s"settings.general.fSize

	copy := vars.cloneframes.list.Clone(), copy.Delete("settings_cloneframe"), LLK_PanelDimensions(copy, fSize, wList, hList,,,,, 1), wList := Max(wList, 12*fWidth)
	For cloneframe, val in vars.cloneframes.list
	{
		If (cloneframe = "settings_cloneframe")
			Continue

		Gui_Label(GUI, "Section xs w" wList " gSettings_cloneframes2", " " cloneframe, "settings_cloneframes toggle" handle, "hwnd.settings.enable_" cloneframe, [slop, 0, slop, 0],,, cButtons, val.enable)
		Gui_Label(GUI, "ys x+0 gSettings_cloneframes2", " " Lang_Trans("global_edit") " ", "settings_cloneframes edit" handle, "hwnd.settings.edit_" cloneframe, 0,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_cloneframes2", "x", "settings_cloneframes delete" handle, "hwnd.settings.del_" cloneframe,,,, cButtons)

		Gui_Label(GUI, "ys x+0 w" fHeight,, "settings_cloneframes groups" handle, "hwnd.settings.group_" cloneframe, [0, slop, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border gSettings_cloneframes2 cBlack Center Limit1 Number HWNDhwnd", % val.group
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings["group_" cloneframe] := hwnd, Gui_AddTooltip(hwnd, "settings_cloneframes groups" handle), handle .= "|"
	}

	If (vars.cloneframes.list.Count() = 1)
		Return

	If (1 = 2)
	{
		Gui, %GUI%: Add, Progress, % "Disabled Section BackgroundWhite x" xHeader + Max(wMax, wHeader) + xMargin " y" yHeader - 1 " w2 h" (hDivider := yLast + hLast - yHeader), 0
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "Section ys BackgroundTrans", % Lang_Trans("m_clone_hide")
		Gui, %GUI%: Font, % "norm s" settings.general.fSize - 2
		Gui, %GUI%: Add, Text, % "ys hp 0x200 Border BackgroundTrans cLime gSettings_cloneframes2 HWNDhwnd", % " " Lang_Trans("global_" (settings.cloneframes.toggle = 1 ? "global" : "custom")) " "
		Gui, %GUI%: Add, Progress, % "Disabled xp yp wp hp Border HWNDhwnd1 Background" vars.settings.cButtons2 " c" vars.settings.cButtons, 100
		vars.hwnd.settings.toggle := hwnd, vars.hwnd.help_tooltips["settings_cloneframes toggle-info"] := hwnd1, handle := ""
		Gui, %GUI%: Font, % "s" settings.general.fSize

		Gui, %GUI%: Add, Text, % "Section xs HWNDhwnd Center w" wDDL " BackgroundTrans", % Lang_Trans("global_inventory")
		ControlGetPos, xHeader1, yHeader1, wHeader1, hHeader1,, % "ahk_id " hwnd
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		For key, val in (settings.cloneframes.toggle = 2 ? vars.cloneframes.list : {"global": {"inventory": settings.cloneframes.inventory}})
		{
			If (key = "settings_cloneframe")
				Continue
			DDL := [Lang_Trans("global_ignore"), Lang_Trans("global_hide"), Lang_Trans("global_show")]
			Gui, %GUI%: Add, Text, % "xs wp h" settings.general.fHeight " Center 0x200 Border BackgroundTrans HWNDhwnd gSettings_cloneframes2 cLime", % DDL[val.inventory + 1]
			Gui, %GUI%: Add, Progress, % "Disabled xp yp wp hp Border HWNDhwnd1 Background" vars.settings.cButtons2 " c" vars.settings.cButtons, 100
			vars.ddl["inventory_" key] := {"cHWND": hwnd, "current": DDL[val.inventory + 1], "list": DDL.Clone(), "fSize": fSize - 2, "color": vars.settings.cButtons}
			ControlGetPos, xLast1, yLast1, wLast1, hLast1,, % "ahk_id " hwnd
			vars.hwnd.settings["inventory_" key] := hwnd, vars.hwnd.help_tooltips["settings_cloneframes toggle-modes" handle] := hwnd1, handle .= "|"
		}
		Gui, %GUI%: Font, % "s" settings.general.fSize

		Gui, %GUI%: Add, Progress, % "Disabled Section ys BackgroundWhite w2 h" yLast1 + hLast1 - (yHeader + hHeader) - settings.general.fHeight/4, 0
		Gui, %GUI%: Add, Text, % "Section ys Center HWNDhwnd_info w" wDDL " BackgroundTrans", % Lang_Trans("m_screen_gamescreen")
		ControlGetPos, xInfo, yInfo, wInfo, hInfo,, % "ahk_id " hwnd_info
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		For key, val in (settings.cloneframes.toggle = 2 ? vars.cloneframes.list : {"global": {"gamescreen": settings.cloneframes.gamescreen}})
		{
			If (key = "settings_cloneframe")
				Continue

			DDL := [Lang_Trans("global_ignore"), Lang_Trans("global_hide"), Lang_Trans("global_show")]
			Gui, %GUI%: Add, Text, % "xs wp h" settings.general.fHeight " Center 0x200 Border BackgroundTrans HWNDhwnd gSettings_cloneframes2 cLime", % DDL[val.gamescreen + 1]
			Gui, %GUI%: Add, Progress, % "Disabled xp yp wp hp Border HWNDhwnd1 Background" vars.settings.cButtons2 " c" vars.settings.cButtons, 100
			vars.ddl["gamescreen_" key] := {"cHWND": hwnd, "current": DDL[val.gamescreen + 1], "list": DDL.Clone(), "fSize": fSize - 2, "color": vars.settings.cButtons}
			handle .= "|", vars.hwnd.settings["gamescreen_" key] := hwnd, vars.hwnd.help_tooltips["settings_cloneframes toggle-modes" handle] := hwnd1
		}

		If vars.poe_version
		{
			Gui, %GUI%: Font, % "s" settings.general.fSize - 2
			Gui, %GUI%: Add, Text, % "Section xs x" xHeader1 - 1 " y+" settings.general.fWidth/2 " w" xInfo + wInfo - xHeader1 " hp 0x200 Center Border BackgroundTrans HWNDhwnd gSettings_cloneframes2" (settings.cloneframes.closebutton_toggle ? " cLime" : " c" settings.general.cDisabled), % " " Lang_Trans("m_clone_closetoggle") " "
			Gui, %GUI%: Add, Progress, % "Disabled xp yp wp hp Border HWNDhwnd1 Background" vars.settings.cButtons2 " c" vars.settings.cButtons, 100
			vars.hwnd.settings.closebutton_toggle := hwnd, vars.hwnd.help_tooltips["settings_cloneframes close button toggle"] := hwnd1
		}
	}

	Gui, %GUI%: Font, % "cAqua bold s" settings.general.fSize - 2
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " w" xMax - x_anchor " BackgroundTrans", % Lang_Trans("m_clone_town")
	Gui, %GUI%: Font, % "cWhite norm s" settings.general.fSize

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section x" x_anchor " HWNDhwnd y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_clone_editing")
	Gui, %GUI%: Font, norm

	vars.hwnd.settings.edit_text := hwnd
	colors := ["3399FF", "FFFF00", "DC3220"], labels := [Lang_Trans("global_coordinates"), Lang_Trans("global_coordinates"), Lang_Trans("global_width") "/" Lang_Trans("global_height")], handle := ""
	For index, val in vars.lang.global_mouse
		Gui_Label(GUI, "ys" (index != 1 ? " x+0" : "") " w" 3*fWidth " Center cBlack", val, "settings_cloneframes corners" handle,, (index = 1 ? [slop, 0, slop, 0] : (index = 3 ? [0, slop, 0, slop] : 0)),,, colors[index])
		, handle .= "|"

	For index, val in [[[vars.client.x + 4 - vars.monitor.x, "xSource"], [vars.client.y + 4 - vars.monitor.y, "ySource"]], [[Round(vars.client.xc - 100), "xTarget"], [vars.client.y + 13 - vars.monitor.y, "yTarget"]], [[200, "width"], [200, "height"]]]
	{
		Gui_Label(GUI, (index = 1 ? "Section " : "") "xs w" wCoords " Center c" colors[index], " " labels[index],,, [slop, 0, slop, 0])

		Gui_Label(GUI, "yp x+0 w" 4*fWidth,, "settings_cloneframes scroll" handle, "cloneframes.scroll." val.1.2,,,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "Hidden xp yp wp hp Border cBlack Number Right Limit4 gCloneframes_SettingsApply HWNDhwnd", % val.1.1
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings[val.1.2] := vars.cloneframes.scroll[val.1.2 "|"] := hwnd, Gui_AddTooltip(hwnd, "settings_cloneframes scroll" handle), handle .= "|"

		Gui_Label(GUI, "yp x+0 w" 4*fWidth,, "settings_cloneframes scroll" handle, "cloneframes.scroll." val.2.2, [0, slop, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "Hidden xp yp wp hp Border cBlack Number Right Limit4 gCloneframes_SettingsApply HWNDhwnd", % val.2.1
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings[val.2.2] := vars.cloneframes.scroll[val.2.2 "|"] := hwnd, Gui_AddTooltip(hwnd, "settings_cloneframes scroll" handle), handle .= "|"
	}

	Gui_Label(GUI, "Section ys", " " Lang_Trans("m_clone_scale",,, 1) " ",,, [slop, 0, slop, 0])

	Gui_Label(GUI, "yp x+0 w" 3.5*fWidth,, "settings_cloneframes scroll" handle, "cloneframes.scroll.xScale", [0, 0, 0, 0],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "Hidden xp yp wp hp Border cBlack Number Center Limit3 gCloneframes_SettingsApply HWNDhwnd", 100
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.xScale := vars.cloneframes.scroll["xScale|"] := hwnd, Gui_AddTooltip(hwnd, "settings_cloneframes scroll" handle), handle .= "|"

	Gui_Label(GUI, "yp x+0 w" 3.5*fWidth,, "settings_cloneframes scroll" handle, "cloneframes.scroll.yScale", [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "Hidden xp yp wp hp Border cBlack Number Center Limit3 gCloneframes_SettingsApply HWNDhwnd", 100
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.yScale := vars.cloneframes.scroll["yScale|"] := hwnd, Gui_AddTooltip(hwnd, "settings_cloneframes scroll" handle), handle .= "|"

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_opacity",,, 1) " ",,, [slop, 0, slop, 0])
	hwnd := Gui_Label(GUI, "ys x+0 w" fHeight " Center", 5, "settings_cloneframes scroll" handle,, [0, slop, 0, slop],,, 0)
	vars.hwnd.settings.opacity := vars.cloneframes.scroll.opacity := hwnd.text

	Gui_Label(GUI, "Section xs c" settings.general.cDisabled, " " Lang_Trans("global_save") " ",, "hwnd.settings.save", [slop, 0, slop, 0],,, cButtons)
	Gui_Label(GUI, "ys x+0 c" settings.general.cDisabled, " " Lang_Trans("global_discard") " ",, "hwnd.settings.discard", [0, slop, 0, slop],,, cButtons)
}

Settings_cloneframes2(cHWND)
{
	local
	global vars, settings, json

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1), name := vars.cloneframes.editing
	If !InStr(check, "del_")
		KeyWait, LButton

	If InStr(check, "performance_")
	{
		IniWrite, % (settings.cloneframes.speed := speed := control), % "ini" vars.poe_version "\clone frames.ini", settings, performance
		Loop 4
		{
			GuiControl, % "+c" (A_Index = speed ? "Lime" : "White"), % vars.hwnd.settings["performance_" A_Index]
			GuiControl, % "movedraw", % vars.hwnd.settings["performance_" A_Index]
		}
		settings.cloneframes.fps := 1000//vars.cloneframes.intervals[speed], Cloneframes_Thread(1, control)
	}
	Else If (check = "add")
		Cloneframes_SettingsAdd()
	Else If InStr(check, "edit_")
	{
		Cloneframes_SettingsRefresh(control)
		For key, hwnd in vars.hwnd.settings
			If InStr(key, "group_")
				GuiControl, +Hidden, % hwnd
	}
	Else If InStr(check, "del_")
	{
		If vars.cloneframes.editing
		{
			LLK_ToolTip(Lang_Trans("m_clone_exitedit"), 1.5,,,, "red")
			Return
		}
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings["delbar_"control], "LButton", cHWND,, 500, "Red", vars.settings.cButtons)
		{
			IniDelete, % "ini" vars.poe_version "\clone frames.ini", % control
			Settings_menu("clone-frames"), Cloneframes_Thread() ;, Settings_ScreenChecksValid()
		}
		Else Return
	}
	Else If InStr(check, "group_")
	{
		IniWrite, % (vars.cloneframes.list[control].group := LLK_ControlGet(cHWND)), % "ini" vars.poe_version "\clone frames.ini", % control, group
		Cloneframes_Thread()
	}
	Else If InStr(check, "enable_")
	{
		If vars.cloneframes.editing
		{
			LLK_ToolTip(Lang_Trans("m_clone_exitedit"), 1.5,,,, "red")
			GuiControl,, % cHWND, % vars.cloneframes.list[control].enable
			Return
		}
		IniWrite, % (vars.cloneframes.list[control].enable := !vars.cloneframes.list[control].enable), % "ini" vars.poe_version "\clone frames.ini", % control, enable
		GuiControl, % "+c" (vars.cloneframes.list[control].enable ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, movedraw, % cHWND
		Init_cloneframes(), Cloneframes_Thread() ;, Settings_ScreenChecksValid()
		GuiControl, % "+c" (!vars.cloneframes.enabled ? settings.general.cDisabled : "White"), % vars.hwnd.settings["clone-frames"]
		GuiControl, % "movedraw", % vars.hwnd.settings["clone-frames"]
	}
	Else If (check = "toggle")
	{
		IniWrite, % (settings.cloneframes.toggle := (settings.cloneframes.toggle = 1 ? 2 : 1)), % "ini" vars.poe_version "\clone frames.ini", settings, toggle
		Settings_menu("clone-frames"), Cloneframes_Thread() ;, Settings_ScreenChecksValid()
	}
	Else If RegexMatch(check, "i)inventory_|gamescreen_")
	{
		If Blank(input := Gui_DropDownList(vars.ddl[check], LLK_WinGetPos(cHWND, "array"), "Center", 1)) || IsObject(input) && Blank(input.1 . input.2)
			Return

		vars.ddl[check].current := input.1
		If (control = "global")
			IniWrite, % input.2 - 1, % "ini" vars.poe_version "\clone frames.ini", settings, % (InStr(check, "inventory") ? "inventory" : "gamescreen") " toggle"
		Else IniWrite, % input.2 - 1, % "ini" vars.poe_version "\clone frames.ini", % control, % (InStr(check, "inventory") ? "inventory" : "gamescreen") " toggle"
	}
	Else If (check = "closebutton_toggle")
	{
		IniWrite, % (settings.cloneframes.closebutton_toggle := !settings.cloneframes.closebutton_toggle), % "ini" vars.poe_version "\clone frames.ini", settings, close button toggle
		Cloneframes_SettingsRefresh()
	}
	Else If (check = "save")
		Cloneframes_SettingsSave()
	Else If (check = "discard")
		Cloneframes_SettingsRefresh()
	Else If (check = "opacity")
	{
		vars.cloneframes.list[name].opacity := LLK_ControlGet(cHWND)
		If vars.general.MultiThreading
			StringSend("clone-edit=" json.dump(vars.cloneframes.list[name]))
	}
	Else LLK_ToolTip("no action")

	If InStr(check, "inventory_") || InStr(check, "gamescreen_")
		Init_cloneframes(), Cloneframes_Thread() ;, Settings_ScreenChecksValid()
}

Settings_donations()
{
	local
	global vars, settings, JSON
	static last_update, live_list, patterns := {0: ["404040", "404040"], 1: ["000000", "F99619"], 2: ["000000", "F05A23"], 3: ["FFFFFF", "F05A23"], 4: ["FF0000", "FFFFFF"]}

	If !vars.settings.donations
		vars.settings.donations := {"Le Toucan": [1, ["june 17, 2024:`ni have arrived. caw, caw"]], "Lightwoods": [4, ["december 23, 2015:`ni can offer you 2 exalted orbs for your mirror", "december 23, 2015:`nsince i'm feeling happy today, i'll give you some maps on top", "december 23, 2015:`n<necropolis map> 5 of these?"]], "Average Redditor": [1, ["june 18, 2024:`nbruh, just enjoy the game"]], "Sanest Redditor": [3, ["august 5, 2023:`nyassss keep making more powerful and intrusive tools so ggg finally bans all ahk scripts"]], "ILoveLootsy": [2, ["february 1, 2016:`ndang yo"]]}

	If (last_update + 120000 < A_TickCount)
	{
		Try donations_new := HTTPtoVar("https://raw.githubusercontent.com/Lailloken/Exile-UI/misc/donations.json")
		If (SubStr(donations_new, 1, 1) . SubStr(donations_new, 0) = "{}")
			vars.settings.donations := JSON.load(donations_new), live_list := 1
	}

	last_update := A_TickCount, dimensions := ["`n"], rearrange := []
	For key, val in vars.settings.donations
		If !val.0
			new_key := LLK_PanelDimensions([StrReplace(key, "|")], settings.general.fSize, width0, height0,,,, 1), dimensions.Push(new_key), rearrange.Push([key, new_key])
		Else dimensions.Push(key)

	For index, val in rearrange
	{
		If (val.1 != val.2)
			vars.settings.donations[val.2] := vars.settings.donations[val.1].Clone(), vars.settings.donations.Delete(val.1)
		vars.settings.donations[val.2].0 := 1
	}

	LLK_PanelDimensions(dimensions, settings.general.fSize - 2, width, height), columns := 5, slop := settings.general.slop, cButtons := settings.general.cButtons
	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, object := vars.settings.donations.Clone()

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection, " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " more info ", "settings_donations howto",,,,, cButtons)
	vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/discussions/407"}

	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ko-fi.com ", "settings_donations kofi",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://ko-fi.com/lailloken"

	Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" columns*width " Center", "exiles who help me stay sane:",,, [1, 1, 0, 0], settings.general.radius, "insert 404040", "404040")
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	While Mod(object.Count(), columns)
		object["ZZZ" A_Index] := [0]

	For key, val in object
		pos := (A_Index = 1) || !Mod(A_Index - 1, columns) ? "Section xs y+0" : "ys x+0"
		, Gui_Label(GUI, pos " w" width " h" height " Center c" patterns[val.1].1 . (!InStr(key, "`n") ? " 0x200" : ""), StrReplace((!val.1 ? "" : key), "|"), (val.1 ? "donation_" key : ""),, 0,, ["404040", patterns[val.1].1], patterns[val.1].2)
	Gui, %GUI%: Font, % "s" settings.general.fSize
	Gui_Label(GUI, "Section xs y+0 w" columns*width " Center", "thanks for the support!",,, [0, 0, 1, 1], settings.general.radius, "insert 404040", "404040")
}

Settings_exchange()
{
	local
	global vars, settings
	static fSize, wExchange, wFont, wEnable, wBalance, wAsync, wName, wChange, wPercent

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, xMargin := settings.general.fWidth * 0.75, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight
	fWidth := settings.general.fWidth, cDisabled := settings.general.cdisabled

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_exchange_currency")], fSize, wExchange, h)
		LLK_PanelDimensions([Lang_Trans("global_font",,, 1) " "], fSize, wFont, h,,, 0)
		LLK_PanelDimensions([Lang_Trans("global_enable")], fSize, wEnable, h)
		LLK_PanelDimensions([Lang_Trans("m_exchange_balance")], fSize, wBalance, h)
		LLK_PanelDimensions([Lang_Trans("m_async_trade")], fSize, wAsync, h)
		LLK_PanelDimensions([Lang_Trans("m_async_fullname")], fSize, wName, h)
		LLK_PanelDimensions([Lang_Trans("m_async_minchange")], fSize, wChange, h)

		target_width := Max(wEnable + wExchange, wFont + 2*fHeight + 3*fWidth + wBalance)
		If (wEnable + wExchange < target_width)
			wExchange := target_width - wEnable
		Else wBalance := target_width - (wFont + 2*fHeight + 3*fWidth)

		target_width := Max(wEnable + wAsync, wName + wChange + 4*fWidth)
		If (wEnable + wAsync < target_width)
			wAsync := target_width - wEnable, wPercent := 4*fWidth
		Else wPercent := target_width - (wName + wChange)
	}
	If (changes := vars.help.settings["recentchanges vaal street"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges vaal street",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Vaal-Street"}

	Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" wEnable " Center gSettings_exchange2", Lang_Trans("global_enable"), "settings_exchange enable", "hwnd.settings.enable", [slop, 0, (slop && !settings.features.exchange), 0],,, cButtons, settings.features.exchange)
	Gui_Label(GUI, "ys x+0" (settings.features.exchange ? " w" wExchange : " c" cDisabled), " " Lang_Trans("m_exchange_currency") " ", "settings_exchange enable|",, [0, slop, 0, (slop && !settings.features.exchange)])
	
	If settings.features.exchange
	{
		Gui_Label(GUI, "Section xs y+0 w" wFont " Center", Lang_Trans("global_font",,, 1),,, [0, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_exchange2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_exchange2", settings.exchange.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_exchange2", "+", "settings_font-size||", "hwnd.settings.font_plus",,,, cButtons)

		Gui_Label(GUI, "ys x+0 w" wBalance " Center gSettings_exchange2", Lang_Trans("m_exchange_balance"), "settings_exchange graphs", "hwnd.settings.graphs", [0, 0, 0, slop],,, cButtons, settings.exchange.graphs)

		count := vars.exchange.transactions.Count(), count1 := 0
		For date, array in vars.exchange.transactions
			count1 += array.Count()

		If (count * count1)
			label := " " Lang_Trans("maptracker_logs") " " count " " Lang_Trans("global_day", (count > 1 ? 2 : 1)) ", " count1 " " Lang_Trans("global_trade", (count1 > 1 ? 2 : 1)) " "
			, Gui_Label(GUI, "Section xs", " " Lang_Trans("maptracker_logs",,, 1) " ",,, [slop, 0, slop, 0])
			, Gui_Label(GUI, "ys x+0", " " count " " Lang_Trans("global_day", (count > 1 ? 2 : 1)) ", " count1 " " Lang_Trans("global_trade", (count1 > 1 ? 2 : 1)) " ",,,,,, 0)
			, Gui_Label(GUI, "ys x+0 gSettings_exchange2", " " Lang_Trans("global_delete") " ", "settings_exchange delete logs", "hwnd.settings.logs_delete", [0, slop, 0, slop],,, cButtons)
	}

	Gui_Label(GUI, "Section xs y+" 2*vars.settings.spacing " w" wEnable " Center gSettings_exchange2", Lang_Trans("global_enable"), "settings_exchange async enable", "hwnd.settings.async_enable", [slop, 0, (slop && !settings.features.async), 0],,, cButtons, settings.features.async)

	Gui_Label(GUI, "ys x+0" (settings.features.async ? " w" wAsync : " c" cDisabled), " " Lang_Trans("m_async_trade") " ", "settings_exchange async enable|",, [0, slop, 0, (slop && !settings.features.async)])
	If settings.features.async
		Gui_Label(GUI, "Section xs y+0 gSettings_exchange2 w" wName " Center", Lang_Trans("m_async_fullname"), "settings_exchange async name", "hwnd.settings.async_name", [0, 0, slop, 0],,, cButtons, settings.async.show_name)
		, Gui_Label(GUI, "ys x+0 w" wChange " Center", Lang_Trans("m_async_minchange"))
		, Gui_Label(GUI, "ys x+0 w" wPercent " Center gSettings_exchange2", settings.async.minchange "%", "settings_exchange async minchange", "hwnd.settings.minchange", [0, 0, 0, slop],,, cButtons, 1)
}

Settings_exchange2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegexMatch(check, "i)font_|logs_delete|minchange")
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.exchange := !settings.features.exchange), % "ini" vars.poe_version "\config.ini", features, enable vaal street
		If WinExist("ahk_id " vars.hwnd.exchange.main)
			Exchange("close")
		Settings_menu("exchange")
	}
	Else If (check = "graphs")
	{
		IniWrite, % (settings.exchange.graphs := !settings.exchange.graphs), % "ini" vars.poe_version "\vaal street.ini", settings, % "show graphs"
		If vars.pics.exchange_trades.graph_day
			DeleteObject(vars.pics.exchange_trades.graph_day), vars.pics.exchange_trades.graph_day := ""
		If vars.pics.exchange_trades.graph_week
			DeleteObject(vars.pics.exchange_trades.graph_week), vars.pics.exchange_trades.graph_week := ""
		If WinExist("ahk_id " vars.hwnd.exchange.main)
			Exchange()
		GuiControl, % "+c" (settings.exchange.graphs ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "logs_delete")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings[check "_bar"], "LButton",,, 500, "Red", vars.settings.cButtons)
		{
			For key, hbm in vars.pics.exchange_trades
				DeleteObject(hbm)
			FileRemoveDir, % "img\GUI\vaal street" vars.poe_version, 1
			vars.pics.exchange_trades := {}, vars.exchange.transactions := {}, vars.exchange.date := 0
			FileDelete, % "ini" vars.poe_version "\vaal street log.ini"
			If WinExist("ahk_id " vars.hwnd.exchange.main)
				Exchange()
			Settings_menu("exchange")
		}
		Else Return

		If vars.pics.exchange_trades.graph_day
			DeleteObject(vars.pics.exchange_trades.graph_day), vars.pics.exchange_trades.graph_day := ""
		If vars.pics.exchange_trades.graph_week
			DeleteObject(vars.pics.exchange_trades.graph_week), vars.pics.exchange_trades.graph_week := ""
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.exchange.fSize := settings.general.fSize
			Else settings.exchange.fSize += (control = "minus") ? -1 : 1, settings.exchange.fSize := (settings.exchange.fSize < 6) ? 6 : settings.exchange.fSize
			GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.exchange.fSize
			Sleep 150
		}
		IniWrite, % settings.exchange.fSize, % "ini" vars.poe_version "\vaal street.ini", settings, font-size
		LLK_FontDimensions(settings.exchange.fSize, height, width), settings.exchange.fWidth := width, settings.exchange.fHeight := height

		If WinExist("ahk_id " vars.hwnd.exchange.main)
			Exchange()
	}
	Else If (check = "async_enable")
	{
		IniWrite, % (settings.features.async := !settings.features.async), % "ini" vars.poe_version "\config.ini", features, enable async trade
		If WinExist("ahk_id " vars.hwnd.async.main)
			AsyncTrade("close")
		If WinExist("ahk_id " vars.hwnd.async_logs.main)
			AsyncTradeLogs("close")
		Settings_menu("exchange")
	}
	Else If (check = "async_name")
	{
		IniWrite, % (settings.async.show_name := !settings.async.show_name), % "ini" vars.poe_version "\vaal street.ini", settings async trade, show full name
		If WinExist("ahk_id " vars.hwnd.async.main)
			AsyncTrade()
		If WinExist("ahk_id " vars.hwnd.async_logs.main)
			AsyncTradeLogs()
		GuiControl, % "+c" (settings.async.show_name ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "minchange")
	{
		input := Gui_Slider(cHWND, [5, settings.async.minchange, 50], 20, ["", "%"], 5)
		IniWrite, % (settings.async.minchange := input), % "ini" vars.poe_version "\vaal street.ini", settings async trade, minimum price change
	}
	Else LLK_ToolTip("no action")
}

Settings_general()
{
	local
	global vars, settings
	static fSize, wTheme, wBlue, wGray, wChoc, wCustom, wContrast

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, cButtons := settings.general.cButtons, cButtons2 := settings.general.cButtons2, slop := settings.general.slop, dev := settings.general.dev
	fWidth := settings.general.fWidth, fHeight := settings.general.fHeight

	If (changes := vars.help.settings["recentchanges major changes"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes", 2) " ", "settings_recentchanges major changes",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki && setup guide ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki"}

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_theme") " ", Lang_Trans("global_design") " "], fSize, wTheme, hTheme,,, 0)
		LLK_PanelDimensions([Lang_Trans("global_gray"), Lang_Trans("global_new")], fSize, wGray, hGray)
		LLK_PanelDimensions([Lang_Trans("global_blue"), Lang_Trans("global_old")], fSize, wBlue, hBlue)
		LLK_PanelDimensions([Lang_Trans("global_choc"), Lang_Trans("global_fill")], fSize, wChoc, hChoc)
		LLK_PanelDimensions([Lang_Trans("global_custom")], fSize, wCustom, hCustom)
		LLK_PanelDimensions([Lang_Trans("global_contrast")], fSize, wContrast, hAnimations)

		If (wContrast < wCustom + 2*fHeight)
			wContrast := wCustom + 2*fHeight
		Else wCustom := wContrast - 2*fHeight
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_general_settings")
	Gui, %GUI%: Font, norm

	multi := vars.general.MultiThreading
	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_multithreading", 3,, 1) " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_general2" (!settings.general.multithread_off && !multi ? " cFF8000" : (multi ? " cLime" : "")), " " Lang_Trans("global_multithreading") " ", "settings_multi-threading multi" (!settings.general.multithread_off && !multi ? " failed" : ""), "hwnd.settings.threads_0",,,, cButtons)
	Gui_Label(GUI, "ys x+0 gSettings_general2" (settings.general.multithread_off ? " cLime" : ""), " " Lang_Trans("global_multithreading", 2) " ", "settings_multi-threading single", "hwnd.settings.threads_1", [0, 1, 0, 1],,, cButtons)

	Gui_Label(GUI, "ys", " " Lang_Trans("m_general_autoclose",,, 1) " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 w" 3 * fWidth " Center gSettings_general2", settings.general.kill.2, "settings_kill time", "hwnd.settings.kill_timeout", [0, 1, 0, 1],,, cButtons, settings.general.kill.1)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	If !vars.poe_version
		Gui_Label(GUI, "ys x+0 gSettings_general2", " " Lang_Trans("m_general_browser") " ", "settings_browser features", "hwnd.settings.browser",,,, cButtons, settings.features.browser)
	Gui_Label(GUI, "ys x+0 gSettings_general2", " " Lang_Trans("m_general_capslock") " ", "settings_capslock toggling", "hwnd.settings.capslock", [0, 1, 0, 1],,, cButtons, settings.general.capslock)

	;If dev
	;	Gui_Label(GUI, "Section xs gSettings_general2", " dev branch ",, "hwnd.settings.dev_env", 1,,, cButtons, settings.general.dev_env)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section x" vars.settings.x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys gSettings_general2", " " Lang_Trans("global_animations") " ", "settings_animations", "hwnd.settings.animations", 1,,, cButtons, settings.general.animations.enable)

	DDL := []
	Loop, Files, data\*, R
		If (A_LoopFileName = "client.txt")
			parse := StrReplace(StrReplace(A_LoopFilePath, "data\"), "\client.txt"), DDL.Push(parse)
	If (dev || DDL.Count() > 1)
		LLK_PanelDimensions(ddl, fSize, wDDL, hDDL)
		, Gui_Label(GUI, "ys", " " Lang_Trans("m_general_language", 5) " ", "settings_lang language",, [1, 0, 1, 0])
		, Gui_Label(GUI, "ys x+0 w" wDDL " Center gSettings_general2 cLime", settings.general.lang, "settings_lang translators", "hwnd.settings.language", [0, 1, 0, 1],,, cButtons)
		, vars.ddl.lang_select := {"cHWND": vars.hwnd.settings.language, "current": settings.general.lang, "list": DDL.Clone(), "fSize": settings.general.fSize, "color": cButtons}

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_general2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3 * fWidth " Center gSettings_general2", settings.general.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_general2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, 1, 0, 1],,, cButtons)

	Gui_Label(GUI, "ys gSettings_general2", " " Lang_Trans("m_general_menuwidget",,, 1) " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_general2", "–", "settings_font-size|||", "hwnd.settings.toolbar_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3 * fWidth " Center gSettings_general2", settings.general.sMenu, "settings_font-size||||", "hwnd.settings.toolbar_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_general2", "+", "settings_font-size|||||", "hwnd.settings.toolbar_plus", [0, 1, 0, 1],,, cButtons)

	Gui_Label(GUI, "Section xs w" wTheme " Center", Lang_Trans("global_theme"),,, [slop, 0, 0, 0])
	Gui_Label(GUI, "ys x+0 w" wGray " Center gSettings_general2", Lang_Trans("global_gray"), "settings_themes", "hwnd.settings.theme_gray",,,, cButtons, [(settings.general.theme = "gray"), "White"])
	Gui_Label(GUI, "ys x+0 w" wBlue " Center gSettings_general2", Lang_Trans("global_blue"), "settings_themes|", "hwnd.settings.theme_blue",,,, cButtons, [(settings.general.theme = "blue"), "White"])
	Gui_Label(GUI, "ys x+0 w" wChoc " Center gSettings_general2", Lang_Trans("global_choc"), "settings_themes||", "hwnd.settings.theme_choc",,,, cButtons, [(settings.general.theme = "choc"), "White"])
	Gui_Label(GUI, "ys x+0 w" wCustom " Center gSettings_general2", Lang_Trans("global_custom"), "settings_themes custom", "hwnd.settings.theme_custom",,,, cButtons, [(settings.general.theme = "custom"), "White"])
	Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_general2",, "settings_themes color1", "hwnd.settings.themecolor_1",,, "push 000000", settings.general.themecustom1)
	Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_general2",, "settings_themes color2", "hwnd.settings.themecolor_2", [0, slop, 0, 0],, "push 000000", settings.general.themecustom2)

	Gui_Label(GUI, "Section xs y+0 w" wTheme " Center", Lang_Trans("global_design"),,, [0, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wGray " Center gSettings_general2", Lang_Trans("global_new"), "settings_themes new", "hwnd.settings.slop1",,,, cButtons, [slop, "White"])
	Gui_Label(GUI, "ys x+0 w" wBlue " Center gSettings_general2", Lang_Trans("global_old"), "settings_themes old", "hwnd.settings.slop0",,,, cButtons, [!slop, "White"])
	Gui_Label(GUI, "ys x+0 w" wChoc " Center gSettings_general2", Lang_Trans("global_fill"), "settings_fill", "hwnd.settings.fill",,,, cButtons, settings.general.fill)
	Gui_Label(GUI, "ys x+0 w" wContrast " Center gSettings_general2", Lang_Trans("global_contrast"), "settings_contrast", "hwnd.settings.contrast", [0, 0, 0, slop],,, cButtons, settings.general.contrast)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_general_charleague")
	Gui, %GUI%: Font, norm

	Settings_LeagueSelection(yCoord, width)
	If vars.log.file_location
		Settings_CharTracking("general", width, yCoord)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor . (vars.log.file_location ? " y+" vars.settings.spacing : " y" yCoord + vars.settings.spacing) " BackgroundTrans", % Lang_Trans("global_troubleshoot") . Lang_Trans("global_colon")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys gSettings_WriteTest", " " Lang_Trans("m_general_start") " ", "settings_write permissions",, slop,,, cButtons)
	Gui, %GUI%: Add, Progress, % "Disabled ys x+0 w8 hp Vertical Range0-700 BackgroundBlack cGreen HWNDhwnd0", 0
	vars.hwnd.settings.bar_writetest := hwnd0
}

Settings_general2(cHWND := "")
{
	local
	global vars, settings
	static char_wait

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1), update := vars.update
	If !RegExMatch(check, "i)winbar|font_|toolbar_|kill_timeout")
	{
		KeyWait, LButton
		KeyWait, RButton
	}

	Switch check
	{
		Case "winbar":
			While GetKeyState("LButton", "P") ;dragging the window
			{
				WinGetPos, xWin, yWin, wWin, hWin, % "ahk_id " vars.hwnd.settings.main
				MouseGetPos, xMouse, yMouse
				While GetKeyState("LButton", "P")
				{
					LLK_Drag(wWin, hWin, xPos, yPos, 1,,, xMouse - xWin, yMouse - yWin)
					Sleep 15
				}
				WinGetPos, xPos, yPos, w, h, % "ahk_id " vars.hwnd.settings.main
				vars.settings.x := xPos, vars.settings.y := yPos, vars.general.drag := 0
				Return
			}
		Case "dev_env":
			IniWrite, % (settings.general.dev_env := !settings.general.dev_env), % "ini" vars.poe_version "\config.ini", Settings, dev env
			GuiControl, % "+c" (settings.general.dev_env ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "kill_timeout":
			input := Gui_Slider(cHWND, [0, settings.general.kill.2, 10], 20)
			IniWrite, % (settings.general.kill.1 := Blank(input) ? 0 : input), % "ini\config.ini", Settings, kill script		;these are still split into 2 for back-compat
			IniWrite, % (settings.general.kill.2 := Blank(input) ? 0 : input), % "ini\config.ini", Settings, kill-timeout
			GuiControl, % "+c" (input ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "browser":
			settings.features.browser := !settings.features.browser
			IniWrite, % settings.features.browser, % "ini" vars.poe_version "\config.ini", settings, enable browser features
			GuiControl, % "+c" (settings.features.browser ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "capslock":
			IniWrite, % !settings.general.capslock, % "ini" vars.poe_version "\config.ini", settings, enable capslock-toggling
			IniWrite, general, % "ini" vars.poe_version "\config.ini", versions, reload settings
			Reload
			ExitApp
		Case "animations":
			IniWrite, % (settings.general.animations.enable := !settings.general.animations.enable), % "ini\config.ini", settings, animations
			GuiControl, % "+c" (settings.general.animations.enable ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "language":
			If Blank(input := Gui_DropDownList(vars.ddl.lang_select, LLK_WinGetPos(cHWND, "array"), "Center",, "Center"))
				Return
			IniWrite, % """" input """", % "ini" vars.poe_version "\config.ini", settings, language
			IniWrite, % vars.settings.active, % "ini" vars.poe_version "\config.ini", Versions, reload settings
			Reload
			ExitApp
		Case "fill":
			IniWrite, % (settings.general.fill := !settings.general.fill), % "ini\config.ini", settings, fill panels
			Settings_menu()
		Case "contrast":
			IniWrite, % (settings.general.contrast := !settings.general.contrast), % "ini\config.ini", settings, high contrast
			Settings_menu(), refresh_guide := 1
		Default:
			If InStr(check, "slop")
			{
				IniWrite, % (settings.general.slop := SubStr(check, 0)), % "ini\config.ini", settings, rounded corners ;store it globally, for both games
				Settings_menu()
			}
			Else If InStr(check, "threads_")
			{
				If (settings.general.multithread_off = control)
					Return
				IniWrite, % control, % "ini\config.ini", Settings, disable multi-threading
				IniWrite, % "general", % "ini" vars.poe_version "\config.ini", Versions, reload settings
				Reload
				ExitApp
			}
			Else If InStr(check, "font_")
			{
				While GetKeyState("LButton", "P")
				{
					If (control = "minus")
						settings.general.fSize -= (settings.general.fSize > 6) ? 1 : 0
					Else If (control = "reset")
						settings.general.fSize := LLK_FontDefault()
					Else settings.general.fSize += 1
					GuiControl, text, % vars.hwnd.settings.font_reset, % settings.general.fSize
					Sleep 150
				}
				LLK_FontDimensions(settings.general.fSize, font_height, font_width), settings.general.fheight := font_height, settings.general.fwidth := font_width, settings.general.radius := Ceil((font_height - 2)/3)
				LLK_FontDimensions(settings.general.fSize - 4, font_height, font_width), settings.general.fheight2 := font_height, settings.general.fwidth2 := font_width, settings.general.radius2 := Ceil((font_height - 2)/3)
				IniWrite, % settings.general.fSize, % "ini" vars.poe_version "\config.ini", Settings, font-size
				For key, hbm in vars.pics.settings_lootfilter
					DeleteObject(hbm)
				vars.pics.settings_lootfilter := {}
				Settings_menu("general")
			}
			Else If InStr(check, "toolbar_")
			{
				While GetKeyState("LButton", "P")
				{
					If (control = "minus")
						settings.general.sMenu -= (settings.general.sMenu > 10) ? 1 : 0
					Else If (control = "reset")
						settings.general.sMenu := Max(settings.general.fSize, 10)
					Else settings.general.sMenu += 1
					GuiControl, text, % vars.hwnd.settings.toolbar_reset, % settings.general.sMenu
					Sleep 150
				}
				IniWrite, % settings.general.sMenu, % "ini" vars.poe_version "\config.ini", Settings, menu-widget size
				LLK_FontDimensions(settings.general.sMenu, height, width), settings.general.wMenu := width
				For key, hbm in vars.pics.radial.menu
					DeleteObject(hbm)
				vars.pics.radial.menu := {}
			}
			Else If InStr(check, "theme_")
			{
				If (vars.system.click = 2)
				{
					IniWrite, % (settings.general["themecustom1"] := settings.general.themes.custom.1 :=  settings.general.themes[control].1), % "ini\config.ini", settings, custom color 1
					IniWrite, % (settings.general["themecustom2"] := settings.general.themes.custom.2 :=  settings.general.themes[control].2), % "ini\config.ini", settings, custom color 2
				}
				Else IniWrite, % (settings.general.theme := theme := control), % "ini\config.ini", settings, theme
			}
			Else If InStr(check, "themecolor_")
			{
				If (vars.system.click = 2)
					rgb := settings.general["themecustom" control "_default"]
				Else If Blank(rgb := RGB_Picker(settings.general["themecustom" control]))
					Return
				IniWrite, % (settings.general.theme := "custom"), % "ini\config.ini", settings, theme
				IniWrite, % """" (settings.general["themecustom" control] := settings.general.themes.custom[control] := rgb) """", % "ini\config.ini", settings, % "custom color " control
			}
			Else LLK_ToolTip("no action")

			If InStr(check, "theme")
			{
				settings.general.cButtons := settings.general.themes[settings.general.theme].1, settings.general.cButtons2 := settings.general.themes[settings.general.theme].2
				settings.general.cDisabled := RGB_Middle(settings.general.cButtons,, 1), Settings_menu(), refresh_guide := 1
			}
			If RegexMatch(check, "i)theme|slop")
				For type in {"menu": 1, "macros": 1}
				{
					For key, hbm in vars.pics.radial[type]
						DeleteObject(hbm)
					vars.pics.radial[type] := {}
				}
	}
	If refresh_guide && LLK_Overlay(vars.hwnd.leveltracker.main, "check")
		Leveltracker_Progress(1)
}

Settings_hotkeys()
{
	local
	global vars, settings
	static fSize, wHotkeys, wHotkeys2, wMovekey, wCtrl

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_hotkeys_omnikey_new",,, 1), Lang_Trans("m_hotkeys_widget",,, 1), Lang_Trans("m_hotkeys_menukey",,, 1), Lang_Trans("m_hotkeys_restartkey",,, 1)], fSize, wHotkeys, hHotkeys)
		LLK_PanelDimensions([Lang_Trans("m_hotkeys_omnikey_new",,, 1) " 2"], fSize, wHotkeys2, hHotkeys2)
		LLK_PanelDimensions([Lang_Trans("m_hotkeys_movekey",,, 1)], fSize, wMovekey, hMovekey)
		LLK_PanelDimensions([Lang_Trans("global_ctrl"), Lang_Trans("global_alt")], fSize, wCtrl, hCtrl), wCtrl := Max(wCtrl, 4*settings.general.fWidth)
	}

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, wEdits := 2*wCtrl, slop := settings.general.slop, cButtons := settings.general.cButtons, radius := settings.general.radius
	vars.settings.tabblock_provisional := settings.hotkeys.tabblock, vars.settings.emergencykey_ctrl_provisional := settings.hotkeys.emergencykey_ctrl, vars.settings.emergencykey_alt_provisional := settings.hotkeys.emergencykey_alt
	fWidth := settings.general.fWidth, fHeight := settings.general.fHeight, spacing := vars.settings.spacing, rebound_c := settings.hotkeys.rebound_c

	If (changes := vars.help.settings["recentchanges hotkeys"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges hotkeys",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website",,,,, cButtons), vars.URLs := {(hwnd.text): "https://www.autohotkey.com/docs/v1/KeyList.htm"}
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: format ", "settings_website|",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/Hotkeys.htm"

	If !vars.client.stream || settings.features.leveltracker
	{
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_hotkeys_settings")
		Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd0", % "HBitmap:*" vars.pics.global.help
		Gui, %GUI%: Font, norm
		vars.hwnd.help_tooltips["settings_hotkeys ingame-keybinds"] := hwnd0
	}

	If !vars.client.stream
		Gui_Label(GUI, "Section xs gSettings_hotkeys2", " " Lang_Trans("m_hotkeys_ckey2") " ",, "hwnd.settings.rebound_c", slop,, (rebound_c ? "insert 00FFFF" : ""), cButtons, rebound_c)

	If (settings.features.leveltracker * settings.leveltracker.fade * settings.leveltracker.fade_hover)
	{
		Gui_Label(GUI, "Section xs w" Max(wMovekey, wHotkeys, (rebound_c ? wHotkeys2 : 0)) " Right", Lang_Trans("m_hotkeys_movekey",,, 1) " ", "settings_hotkeys movekey",, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_hotkeys formatting",, [0, slop, 0, slop],,, "0x01000000")
		Gui, %GUI%: Font, % "s"settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border gSettings_hotkeys2 HWNDhwnd cBlack", % settings.hotkeys.movekey
		vars.hwnd.settings.movekey := hwnd, movekey := 1, Gui_AddTooltip(hwnd, "settings_hotkeys formatting")
		Gui, %GUI%: Font, % "s"settings.general.fSize
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_hotkeys_settings", 2)
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Hidden ys gSettings_hotkeys2 cRed", " " Lang_Trans("global_restart", 2) " ",, ["hwnd.settings.apply", "_bar"], slop,, "push FF0000", cButtons)
	Gui, %GUI%: Add, Text, % "xp yp wp hp BackgroundTrans", % ""
	width := (rebound_c ? Max(wHotkeys, wHotkeys2, (movekey ? wMovekey : 0)) : Max(wHotkeys, (movekey ? wMovekey : 0)))

	Gui_Label(GUI, "Section xs w" width " Right", Lang_Trans("m_hotkeys_omnikey_new",,, 1) " ", "settings_hotkeys omnikey-info",, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_hotkeys formatting|",,,,, "0x01000000")
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd gSettings_hotkeys2", % settings.hotkeys.omnikey
	Gui, %GUI%: Font, % "s" settings.general.fSize
	Gui_Label(GUI, "ys x+0 cFF8000", " " Lang_Trans("m_hotkeys_exclusive") " ", "settings_hotkeys omniblock",, [0, slop, 0, slop],,, 0)
	vars.hwnd.settings.omnikey := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting|")

	If rebound_c
	{
		Gui_Label(GUI, "Section xs w" Max(wHotkeys, wHotkeys2, (movekey ? wMovekey : 0)) " Right", Lang_Trans("m_hotkeys_omnikey_new",,, 1) " 2 ", "settings_hotkeys omnikey2",, [slop, 0, slop, 0],, (rebound_c ? "insert 00FFFF" : ""))
		Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_hotkeys formatting||",,,, (rebound_c ? "insert 00FFFF" : ""), "0x01000000")
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd gSettings_hotkeys2", % settings.hotkeys.omnikey2
		vars.hwnd.settings.omnikey2 := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting||")
		Gui, %GUI%: Font, % "s" settings.general.fSize
		Gui_Label(GUI, "ys x+0 cFF8000", " " Lang_Trans("m_hotkeys_exclusive") " ", "settings_hotkeys omniblock|",, [0, slop, 0, slop],, (rebound_c ? "insert 00FFFF" : ""), 0)
	}

	Gui_Label(GUI, "Section xs w" width " Right", Lang_Trans("m_hotkeys_widget",,, 1) " ", "settings_hotkeys tab",, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_hotkeys formatting|||",,,,, "0x01000000")
	Gui, %GUI%: Font, % "s"settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd gSettings_hotkeys2", % settings.hotkeys.tab
	vars.hwnd.settings.tab := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting|||")
	Gui, %GUI%: Font, % "s"settings.general.fSize

	Gui_Label(GUI, "ys x+0 gSettings_hotkeys2", " " Lang_Trans("m_hotkeys_exclusive") " ", "settings_hotkeys omniblock||", "hwnd.settings.tabblock", [0, slop, 0, slop],,, cButtons, vars.settings.tabblock_provisional)
	Gui_Label(GUI, "Section xs w" width " Right", Lang_Trans("m_hotkeys_menukey",,, 1) " ", "settings_hotkeys menu-widget alternative",, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_hotkeys formatting||||",, [0, slop, 0, slop],,, "0x01000000")
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border HWNDhwnd gSettings_hotkeys2 cBlack", % settings.hotkeys.menuwidget
	vars.hwnd.settings.menuwidget := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting||||")
	Gui, %GUI%: Font, % "s"settings.general.fSize

	Gui_Label(GUI, "Section xs w" width " h" 2*settings.general.fHeight - 2 " Right 0x200", Lang_Trans("m_hotkeys_restartkey",,, 1) " ", "settings_hotkeys restart",, [slop, 0, slop, 0], radius)
	For index, val in ["ctrl", "alt"]
		Gui_Label(GUI, (index = 1 ? "Section " : "") "ys x+0 w" wCtrl " Center gSettings_hotkeys2", Lang_Trans("global_" val), "settings_hotkeys modifiers" handle, "hwnd.settings.emergencykey_" val, [0, (slop && index = 2), 0, 0],,, cButtons, settings.hotkeys["emergencykey_" val]), handle .= "|"
	Gui_Label(GUI, "xs y+0 w" wEdits,, "settings_hotkeys formatting|||||",, [0, 0, 0, slop],,, "0x01000000")
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border HWNDhwnd gSettings_hotkeys2 cBlack", % settings.hotkeys.emergencykey
	vars.hwnd.settings.emergencykey := hwnd, Gui_AddTooltip(hwnd, "settings_hotkeys formatting|||||")
	Gui, %GUI%: Font, % "s" settings.general.fSize
}

Settings_hotkeys2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), keycheck := {}
	If (check = 0)
		check := A_GuiControl

	settings.hotkeys.omnikey := LLK_ControlGet(vars.hwnd.settings.omnikey)
	settings.hotkeys.omnikey2 := LLK_ControlGet(vars.hwnd.settings.omnikey2)
	settings.hotkeys.tab := LLK_ControlGet(vars.hwnd.settings.tab), settings.hotkeys.tabblock := vars.settings.tabblock_provisional
	settings.hotkeys.emergencykey := LLK_ControlGet(vars.hwnd.settings.emergencykey)
	settings.hotkeys.emergencykey_ctrl := vars.settings.emergencykey_ctrl_provisional, settings.hotkeys.emergencykey_alt := vars.settings.emergencykey_alt_provisional

	Switch check
	{
		Case "rebound_c":
			settings.hotkeys.rebound_c := !settings.hotkeys.rebound_c
			Settings_menu("hotkeys", 1)
		Case "tabblock":
			vars.settings.tabblock_provisional := !vars.settings.tabblock_provisional
			GuiControl, % "+c" (vars.settings.tabblock_provisional ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "emergencykey_ctrl":
			vars.settings[check "_provisional"] := !vars.settings[check "_provisional"]
			GuiControl, % "+c" (vars.settings[check "_provisional"] ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "emergencykey_alt":
			vars.settings[check "_provisional"] := !vars.settings[check "_provisional"]
			GuiControl, % "+c" (vars.settings[check "_provisional"] ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "apply":
			If settings.hotkeys.rebound_c && Blank(LLK_ControlGet(vars.hwnd.settings.omnikey2))
			{
				WinGetPos, xControl, yControl, wControl, hControl, % "ahk_id " vars.hwnd.settings.omnikey2
				LLK_ToolTip(Lang_Trans("m_hotkeys_error", 4), 3, xControl + wControl, yControl,, "red")
				Return
			}
			For index, val in ["omnikey", "omnikey2", "tab", "emergencykey", "movekey", "menuwidget"]
			{
				If !vars.hwnd.settings[val]
					Continue
				hotkey := LLK_ControlGet(vars.hwnd.settings[val])

				If !Hotkeys_VK(hotkey) && !(Blank(hotkey) && val = "menuwidget") || Blank(hotkey) && (val != "menuwidget")
				{
					WinGetPos, x, y, w,, % "ahk_id "vars.hwnd.settings[val]
					LLK_ToolTip(Lang_Trans("m_hotkeys_error"),, x + w, y,, "red")
					Return
				}

				If keycheck[(LLK_ControlGet(vars.hwnd.settings[val "_ctrl"]) ? "^" : "") . (LLK_ControlGet(vars.hwnd.settings[val "_alt"]) ? "!" : "") . hotkey]
				{
					LLK_ToolTip(Lang_Trans("m_hotkeys_error", 2), 1.5,,,, "red")
					Return
				}
				If !Blank(hotkey)
					keycheck[(LLK_ControlGet(vars.hwnd.settings[val "_ctrl"]) ? "^" : "") . (LLK_ControlGet(vars.hwnd.settings[val "_alt"]) ? "!" : "") . hotkey] := 1
			}
			IniWrite, % """" settings.hotkeys.rebound_c """", % "ini" vars.poe_version "\hotkeys.ini", settings, c-key rebound

			IniWrite, % """" LLK_ControlGet(vars.hwnd.settings.omnikey) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, omni-hotkey
			IniWrite, % """" LLK_ControlGet(vars.hwnd.settings.omnikey2) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, omni-hotkey2

			IniWrite, % """" LLK_ControlGet(vars.hwnd.settings.tab) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, tab replacement
			IniWrite, % """" vars.settings.tabblock_provisional """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, block tab-key's native function

			If vars.hwnd.settings.movekey
				IniWrite, % """" LLK_ControlGet(vars.hwnd.settings.movekey) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, move-key

			IniWrite, % """" LLK_ControlGet(vars.hwnd.settings.emergencykey) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, emergency hotkey
			IniWrite, % """" vars.settings.emergencykey_ctrl_provisional """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, emergency key ctrl
			IniWrite, % """" vars.settings.emergencykey_alt_provisional """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, emergency key alt

			IniWrite, % """" ((menuwidget := LLK_ControlGet(vars.hwnd.settings.menuwidget)) = "" ? "blank" : menuwidget) """", % "ini" vars.poe_version "\hotkeys.ini", hotkeys, menu-widget alternative

			IniWrite, hotkeys, % "ini" vars.poe_version "\config.ini", versions, reload settings
			KeyWait, LButton
			Reload
			ExitApp
	}
	GuiControl, -Hidden, % vars.hwnd.settings.apply
	GuiControl, -Hidden, % vars.hwnd.settings.apply_bar
}

Settings_iteminfo()
{
	local
	global vars, settings
	static fSize, wActive, wReset, wDesired, wUndesired, wActivation, wTier

	GUI := "settings_menu" vars.settings.GUI_toggle, profile := settings.iteminfo.profile, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons
	fHeight := settings.general.fHeight, fWidth := settings.general.fWidth

	If (settings.general.lang_client = "unknown")
	{
		Settings_unsupported()
		Return
	}

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_iteminfo2", " " Lang_Trans("global_enable") " ", "settings_iteminfo enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.iteminfo)

	If settings.features.iteminfo && vars.help.settings["recentchanges item-info"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges item-info",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Item-info"}

	If !settings.features.iteminfo
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_active",,, 1), Lang_Trans("global_name",,, 1)], fSize, wActive, hActive)
		LLK_PanelDimensions([Lang_Trans("m_iteminfo_profiles", 3)], fSize, wReset, hReset)
		LLK_PanelDimensions([Lang_Trans("m_iteminfo_desired")], fSize, wDesired, hDesired)
		LLK_PanelDimensions([Lang_Trans("m_iteminfo_undesired")], fSize, wUndesired, hUndesired)
		If (wDesired + wUndesired > wReset)
			wReset := wDesired + wUndesired
		Else While (wDesired + wUndesired < wReset)
			wUndesired += 1

		LLK_PanelDimensions([Lang_Trans("global_activation",,, 1), Lang_Trans("m_iteminfo_modbars",,, 1), Lang_Trans("m_iteminfo_affixinfo",,, 1)], fSize, wActivation, hActivation)
		LLK_PanelDimensions([Lang_Trans("global_tier"), Lang_Trans("global_ilvl")], settings.general.fSize, wTier, hTier)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_iteminfo_profiles")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs w" wActive " Center", Lang_Trans("global_active",,, 1),,, [slop, 0, 0, 0])
	Loop 5
		handle .= "|"
		, Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_iteminfo2", A_Index, "settings_iteminfo profiles" handle, "hwnd.settings.profile_" A_Index, [0, (A_Index = 5 && slop), 0, 0],,, cButtons, [(settings.iteminfo.profile = A_Index), "White"])

	Gui_Label(GUI, "xs y+0 w" wActive " Center", Lang_Trans("global_name",,, 1),,, [0, 0, slop, 0])
	Gui_Label(GUI, "yp x+0 w" 5*fHeight,, "settings_iteminfo profile name",, [0, 0, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack gSettings_iteminfo2 HWNDhwnd", % settings.iteminfo["profile_name" profile]
	Gui, %GUI%: Add, Button, % "Hidden xp yp wp hp Default HWNDhwnd1 gSettings_iteminfo2", ok
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.profile_name := hwnd, vars.hwnd.settings.ok_button := hwnd1, Gui_AddTooltip(hwnd, "settings_iteminfo profile name")

	Gui_Label(GUI, "ys w" wReset " Center", Lang_Trans("m_iteminfo_profiles", 3,, 1),,, [slop, slop, 0, 0])
	Gui_Label(GUI, "xp y+0 w" wDesired " Center gSettings_iteminfo2", Lang_Trans("m_iteminfo_desired"), "settings_iteminfo reset", "hwnd.settings.desired", [0, 0, slop, 0],,, cButtons)
	Gui_Label(GUI, "yp x+0 w" wUndesired " Center gSettings_iteminfo2", Lang_Trans("m_iteminfo_undesired"), "settings_iteminfo reset|", "hwnd.settings.undesired", [0, 0, 0, slop],,, cButtons)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs y+"vars.settings.spacing " h" settings.general.fHeight " 0x200 Section Center BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs w" wActivation " Center", Lang_Trans("global_activation",,, 1),,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_toggle") " ", "settings_iteminfo toggle", "hwnd.settings.activation_toggle",,,, cButtons, [(settings.iteminfo.activation = "toggle"), "White"])
	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_hold") " ", "settings_iteminfo hold", "hwnd.settings.activation_hold",,,, cButtons, [(settings.iteminfo.activation = "hold"), "White"])
	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_shiftclick") " ", "settings_iteminfo shift-click", "hwnd.settings.trigger", [0, slop, 0, slop],,, cButtons, settings.iteminfo.trigger)

	Gui_Label(GUI, "Section xs w" wActivation " Center", Lang_Trans("m_iteminfo_modbars",,, 1),,, [slop, 0, slop, 0])

	If vars.poe_version
		For index, val in ["tier", "global", "ilevel"]
			Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_" (index = 3 ? "ilvl" : val)) " ", "settings_iteminfo modbars " val, "hwnd.settings.roll_range" index,,,, cButtons, [(settings.iteminfo.roll_range = index), "White"])

	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_hide", 2) " ", "settings_iteminfo modrolls", "hwnd.settings.modrolls", [0, slop, 0, slop],,, cButtons, settings.iteminfo.modrolls)

	Gui_Label(GUI, "Section xs w" wActivation " Center", Lang_Trans("m_iteminfo_affixinfo",,, 1),,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_icon") " ", "settings_iteminfo affix-info icon", "hwnd.settings.affixinfo_1",,,, cButtons, [(settings.iteminfo.affixinfo = 1), "White"])

	If vars.poe_version
		For key, val in {0: "", 2: "ilvl", 3: "maxtier"}
			If key
				Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans((key = 2 ? "global_" : "m_iteminfo_") val) " ", "settings_iteminfo affix-info " (key = 3 ? "max tier" : val), "hwnd.settings.affixinfo_" key
				,,,, cButtons, [(settings.iteminfo.affixinfo = key), "White"])

	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_off") " ", "settings_iteminfo affix-info off", "hwnd.settings.affixinfo_0", [0, slop, 0, slop],,, cButtons, [(settings.iteminfo.affixinfo = 0), "White"])

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	If !stats
		Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("m_iteminfo_basestats") " ", "settings_iteminfo base-info", "hwnd.settings.itembase",,,, cButtons, settings.iteminfo.itembase)

	If vars.poe_version
		Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("m_iteminfo_qualscaling") " ", "settings_iteminfo quality scaling", "hwnd.settings.qual_scaling", [0, 1, 0, 1],,, cButtons, settings.iteminfo.qual_scaling)
	Else Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("m_iteminfo_stattrack") " ", "settings_iteminfo league-start", "hwnd.settings.compare", [0, 1, 0, 1],,, cButtons, settings.iteminfo.compare)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center BackgroundTrans y+"vars.settings.spacing, % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys", " " Lang_Trans("global_font") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_iteminfo2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_iteminfo2", settings.iteminfo.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_iteminfo2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Loop 2
		Gui_Label(GUI, (A_Index = 1 ? "Section xs" : "ys x+0"), " " (A_Index = 1 ? Lang_Trans("global_global") : Lang_Trans("m_iteminfo_iclass")) " ",,, [(slop && A_Index = 1), 0, (slop && A_Index = 1), 0])
		, Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_iteminfo2",, "settings_iteminfo marking " (A_Index = 1 ? "global" : "class"), "hwnd.settings.marking_desired" (A_Index = 1 ? "" : "_class"),,, "push 000000", settings.iteminfo.colors_marking[A_Index + A_Index//2])
		, Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_iteminfo2",, "settings_iteminfo marking " (A_Index = 1 ? "global" : "class") "|", "hwnd.settings.marking_undesired" (A_Index = 1 ? "" : "_class"),,, "push 000000", settings.iteminfo.colors_marking[A_Index + A_Index//2 + 1])

	Gui_Label(GUI, "ys x+0 gSettings_iteminfo2", " " Lang_Trans("global_override") " ", "settings_iteminfo override", "hwnd.settings.override", [0, slop, 0, slop],,, cButtons, settings.iteminfo.override)

	Gui_Label(GUI, "Section xs w" wTier " Center", Lang_Trans("global_tier"), "settings_iteminfo item-tier",, [slop, 0, (settings.iteminfo.affixinfo != 2 && slop), 0]), handle := ""
	Loop 8
		parse := (A_Index = 1 ? 7 : A_Index - 2), handle .= "|"
		, Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center cBlack gSettings_iteminfo2", (A_Index = 1 ? Lang_Trans("m_iteminfo_fractured") : (A_Index = 2 ? "#" : parse)), "settings_iteminfo item-tier" handle, "hwnd.settings.tier_" parse, (A_Index = 8 ? [0, slop, 0, slop] : 0),, "push 000000", settings.iteminfo.colors_tier[parse])

	If (settings.iteminfo.affixinfo = 2)
	{
		Gui_Label(GUI, "Section xs y+0 w" wTier " Center", Lang_Trans("global_ilvl"), "settings_iteminfo item-level",, [0, 0, slop, 0]), handle := ""
		Loop 8
			color := (settings.iteminfo.colors_ilvl[A_Index] = "ffffff") && (A_Index = 1) ? "Red" : "Black", handle .= "|"
			, Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_iteminfo2 c" color, settings.iteminfo.ilevels[A_Index], "settings_iteminfo item-level" handle, "hwnd.settings.ilvl_" A_Index, (A_Index = 8 ? [0, 0, 0, slop] : 0),, "push 000000", settings.iteminfo.colors_ilvl[A_Index])
	}

	;If vars.poe_version || (settings.general.lang_client != "english")
		Return

	colors := [settings.iteminfo.colors_tier.1, settings.iteminfo.colors_tier.6]
	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section Center BackgroundTrans HWNDhwnd0 y+"vars.settings.spacing, % Lang_Trans("m_iteminfo_rules")
	Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd0", % "HBitmap:*" vars.pics.global.help
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Checkbox, % "Section xs BackgroundTrans 0x400 gSettings_iteminfo2 HWNDhwnd02 c" colors.2 " Checked"settings.iteminfo.rules.attacks, % Lang_Trans("m_iteminfo_rules", 3)
	vars.hwnd.settings.rule_attacks := hwnd02, vars.hwnd.help_tooltips["settings_iteminfo rules"] := hwnd0
	GuiControlGet, text_, Pos, % hwnd02
	checkbox_spacing := text_w + settings.general.fWidth/2

	Gui, %GUI%: Add, Checkbox, % "ys xp+"checkbox_spacing "BackgroundTrans 0x400 gSettings_iteminfo2 HWNDhwnd03 c" colors.2 " Checked"settings.iteminfo.rules.spells, % Lang_Trans("m_iteminfo_rules", 4)
	vars.hwnd.settings.rule_spells := hwnd03
	Gui, %GUI%: Add, Checkbox, % "ys BackgroundTrans 0x400 gSettings_iteminfo2 HWNDhwnd06 c" colors.2 " Checked"settings.iteminfo.rules.crit, % Lang_Trans("m_iteminfo_rules", 7)
	vars.hwnd.settings.rule_crit := hwnd06
	Gui, %GUI%: Add, Checkbox, % "xs Section BackgroundTrans 0x400 gSettings_iteminfo2 HWNDhwnd04 c" colors.1 " Checked"settings.iteminfo.rules.res, % Lang_Trans("m_iteminfo_rules", 5)
	vars.hwnd.settings.rule_res := hwnd04
	Gui, %GUI%: Add, Checkbox, % "ys xp+"checkbox_spacing " BackgroundTrans 0x400 gSettings_iteminfo2 HWNDhwnd05 c" colors.2 "" " Checked"settings.iteminfo.rules.hitgain, % Lang_Trans("m_iteminfo_rules", 6)
	vars.hwnd.settings.rule_hitgain := hwnd05

	If (settings.general.lang_client != "english")
		Loop 6
			handle .= "|", vars.hwnd.help_tooltips["settings_lang unavailable" . handle] := hwnd0%A_Index%
}

Settings_iteminfo2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegexMatch(check, "font_|^(un){0,1}desired$")
	{
		KeyWait, LButton
		KeyWait, RButton
	}

	If (check = "enable")
	{
		IniWrite, % (settings.features.iteminfo := !settings.features.iteminfo), % "ini" vars.poe_version "\config.ini", Features, enable item-info
		If WinExist("ahk_id " vars.hwnd.iteminfo.main)
			LLK_Overlay(vars.hwnd.iteminfo.main, "destroy")
		Settings_menu("item-info")
		If vars.general.MultiThreading
			StringSend("iteminfo=" settings.features.iteminfo)
		Return
	}
	Else If (check = "profile_name")
	{
		profile := settings.iteminfo.profile, input := LLK_ControlGet(cHWND), edited := (settings.iteminfo["profile_name" profile] != input)
		GuiControl, % "+c" (edited ? "Red" : "Black"), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "ok_button")
	{
		profile := settings.iteminfo.profile
		IniWrite, % """" (settings.iteminfo["profile_name" profile] := LLK_ControlGet(vars.hwnd.settings.profile_name)) """", % "ini" vars.poe_version "\item-checker.ini", settings, % "profile " profile " name"
		GuiControl, % "+cBlack", % vars.hwnd.settings.profile_name
		GuiControl, % "movedraw", % vars.hwnd.settings.profile_name
	}
	Else If InStr(check, "profile_")
	{
		GuiControl, +cWhite, % vars.hwnd.settings["profile_"settings.iteminfo.profile]
		GuiControl, movedraw, % vars.hwnd.settings["profile_"settings.iteminfo.profile]
		GuiControl, +cLime, % vars.hwnd.settings[check]
		GuiControl, movedraw, % vars.hwnd.settings[check]
		IniWrite, % (settings.iteminfo.profile := control), % "ini" vars.poe_version "\item-checker.ini", settings, current profile
		Init_iteminfo()
		GuiControl,, % vars.hwnd.settings.profile_name, % settings.iteminfo["profile_name" settings.iteminfo.profile]
	}
	Else If (check = "desired")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.delbar_desired, "LButton", cHWND,, 500, "Red", vars.settings.cButtons)
		{
			IniRead, parse, % "ini" vars.poe_version "\item-checker.ini", % "highlighting "settings.iteminfo.profile
			Loop, Parse, parse, `n
			{
				key := SubStr(A_LoopField, 1, InStr(A_LoopField, "=") - 1)
				If InStr(key, "highlight")
					IniWrite, % "", % "ini" vars.poe_version "\item-checker.ini", % "highlighting "settings.iteminfo.profile, % key
			}
			Init_iteminfo()
		}
		Else Return
	}
	Else If (check = "undesired")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.delbar_undesired, "LButton", cHWND,, 500, "Red", vars.settings.cButtons)
		{
			IniRead, parse, % "ini" vars.poe_version "\item-checker.ini", % "highlighting "settings.iteminfo.profile
			Loop, Parse, parse, `n
			{
				key := SubStr(A_LoopField, 1, InStr(A_LoopField, "=") - 1)
				If InStr(key, "blacklist")
					IniWrite, % "", % "ini" vars.poe_version "\item-checker.ini", % "highlighting "settings.iteminfo.profile, % key
			}
			Init_iteminfo()
		}
		Else Return
	}
	Else If InStr(check, "activation_")
	{
		IniWrite, % (settings.iteminfo.activation := control), % "ini" vars.poe_version "\item-checker.ini", Settings, activation
		GuiControl, % "+cLime", % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % "+cWhite", % vars.hwnd.settings["activation_" (control = "toggle" ? "hold" : "toggle")]
		GuiControl, % "movedraw", % vars.hwnd.settings["activation_" (control = "toggle" ? "hold" : "toggle")]
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "minus")
				settings.iteminfo.fSize -= (settings.iteminfo.fSize > 6) ? 1 : 0
			Else If (control = "reset")
				settings.iteminfo.fSize := settings.general.fSize
			Else settings.iteminfo.fSize += 1
			GuiControl, text, % vars.hwnd.settings.font_reset, % settings.iteminfo.fSize
			Sleep 150
		}
		LLK_FontDimensions(settings.iteminfo.fSize, height, width), settings.iteminfo.fWidth := width, settings.iteminfo.fHeight := height, vars.iteminfo.UI := {}
		IniWrite, % settings.iteminfo.fSize, % "ini" vars.poe_version "\item-checker.ini", settings, font-size
	}
	Else If (check = "trigger")
	{
		IniWrite, % (settings.iteminfo.trigger := !settings.iteminfo.trigger), % "ini" vars.poe_version "\item-checker.ini", settings, enable wisdom-scroll trigger
		Settings_ScreenChecksValid()
		GuiControl, % "+c" (settings.iteminfo.trigger ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "modrolls")
	{
		IniWrite, % (settings.iteminfo.modrolls := !settings.iteminfo.modrolls), % "ini" vars.poe_version "\item-checker.ini", settings, hide roll-ranges
		GuiControl, % "+c" (settings.iteminfo.modrolls ? "Lime": settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "qual_scaling")
	{
		IniWrite, % (settings.iteminfo.qual_scaling := !settings.iteminfo.qual_scaling), % "ini" vars.poe_version "\item-checker.ini", settings, quality scaling
		GuiControl, % "+c" (settings.iteminfo.qual_scaling ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If InStr(check, "roll_range")
	{
		IniWrite, % (settings.iteminfo.roll_range := SubStr(check, 0)), % "ini" vars.poe_version "\item-checker.ini", settings, roll range
		Loop 3
		{
			GuiControl, % "+c" (A_Index = SubStr(check, 0) ? "Lime" : "White"), % vars.hwnd.settings["roll_range" A_Index]
			GuiControl, % "movedraw", % vars.hwnd.settings["roll_range" A_Index]
		}
	}
	Else If (check = "compare")
	{
		If (settings.general.lang_client != "english")
			Return
		IniWrite, % (settings.iteminfo.compare := !settings.iteminfo.compare), % "ini" vars.poe_version "\item-checker.ini", settings, enable gear-tracking
		Init_iteminfo()
		If vars.general.MultiThreading
			StringSend("iteminfo-compare=" settings.iteminfo.compare)
		Settings_menu("item-info")
	}
	Else If (check = "itembase")
	{
		IniWrite, % (settings.iteminfo.itembase := !settings.iteminfo.itembase), % "ini" vars.poe_version "\item-checker.ini", settings, enable base-info
		GuiControl, % "+c" (settings.iteminfo.itembase ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If InStr(check, "affixinfo_")
	{
		previous := settings.iteminfo.affixinfo
		IniWrite, % (settings.iteminfo.affixinfo := control), % "ini" vars.poe_version "\item-checker.ini", settings, affix-info
		If InStr(previous . control, 2)
			Settings_menu("item-info")
		Else For index, val in (vars.poe_version ? [0, 1, 2, 3] : [0, 1])
		{
			GuiControl, % "+c" (val = control ? "Lime" : "White"), % vars.hwnd.settings["affixinfo_" val]
			GuiControl, % "movedraw", % vars.hwnd.settings["affixinfo_" val]
		}
	}
	Else If InStr(check, "marking_")
	{
		type := (InStr(control, "class") ? (InStr(control, "undesired") ? 4 : 3) : (control = "desired" ? 1 : 2))
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings.iteminfo.colors_marking[type])
		Else picked_rgb := settings.iteminfo.dColors_marking[type]

		If Blank(picked_rgb)
			Return
		IniWrite, % """" (settings.iteminfo.colors_marking[type] := picked_rgb) """", % "ini" vars.poe_version "\item-checker.ini", UI, % StrReplace(control, "_", " ") " highlighting"
		Settings_menu("item-info")
	}
	Else If InStr(check, "tier_")
	{
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings.iteminfo.colors_tier[control])
		If (vars.system.click = 1) && Blank(picked_rgb)
			Return
		Else color := (vars.system.click = 2) ? settings.iteminfo.dColors_tier[control] : picked_rgb
		/*
		If (control = 1 || control = 6)
		{
			If (control = 6)
				Loop, Parse, % "res_weapons, attacks, spells, hitgain, crit", `,, %A_Space%
				{
					GuiControl, +c%color%, % vars.hwnd.settings["rule_"A_LoopField]
					GuiControl, movedraw, % vars.hwnd.settings["rule_"A_LoopField]
				}
			Else
			{
				GuiControl, +c%color%, % vars.hwnd.settings.rule_res
				GuiControl, movedraw, % vars.hwnd.settings.rule_res
			}
		}
		*/
		IniWrite, % """" (settings.iteminfo.colors_tier[control] := color) """", % "ini" vars.poe_version "\item-checker.ini", UI, % (control = 7) ? "fractured" : "tier " control
		Settings_menu("item-info")
	}
	Else If InStr(check, "ilvl_")
	{
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings.iteminfo.Colors_ilvl[control])
		If (vars.system.click = 1) && Blank(picked_rgb)
			Return
		Else color := (vars.system.click = 2) ? settings.iteminfo.dColors_ilvl[control] : picked_rgb

		IniWrite, % """" (settings.iteminfo.colors_ilvl[control] := color) """", % "ini" vars.poe_version "\item-checker.ini", UI, % "ilvl tier "control
		Settings_menu("item-info")
	}
	Else If (check = "override")
	{
		IniWrite, % (settings.iteminfo.override := !settings.iteminfo.override), % "ini" vars.poe_version "\item-checker.ini", settings, enable blacklist-override
		GuiControl, % "+c" (settings.iteminfo.override ? "Lime" : settings.general.cDisabled), % cHWND
	}
	Else If InStr(check, "rule_")
	{
		If (settings.general.lang_client != "english")
		{
			GuiControl,, % cHWND, 0
			Return
		}
		settings.iteminfo.rules[control] := LLK_ControlGet(cHWND)
		parse := (control = "res_weapons") ? "weapon res" : (control = "hitgain") ? "lifemana gain" : control
		IniWrite, % settings.iteminfo.rules[control], % "ini" vars.poe_version "\item-checker.ini", settings, % parse " override"
	}
	Else LLK_ToolTip("no action")

	If WinExist("ahk_id " vars.hwnd.iteminfo.main)
		Iteminfo(1)
}

Settings_leveltracker()
{
	local
	global vars, settings, db
	static fSize, wLeague, wChar, DDL, wDDL, wQuests, wManual, wPoB, wTrees, wHotkeys, wHotkeys2

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, margin := Round(settings.general.fWidth/4), slop := settings.general.slop, cButtons := settings.general.cButtons
	cButtons2 := settings.general.cButtons2, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight, xMargin := vars.settings.xMargin, radius := settings.general.radius
	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_leveltracker2", " " Lang_Trans("global_enable") " ", "settings_leveltracker enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.leveltracker)

	If settings.features.leveltracker && vars.help.settings["recentchanges act-tracker"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges act-tracker",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Act‐Tracker"}
	If !settings.features.leveltracker
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_lvltracker_quests") " + " Lang_Trans("m_lvltracker_quests", 2), Lang_Trans("m_lvltracker_leaguestart"), Lang_Trans("m_lvltracker_optionals")], fSize, wQuests, hQuests), wQuests -= 2
		LLK_PanelDimensions([Lang_Trans("global_manual"), Lang_Trans("global_menu")], fSize, wManual, hManual), LLK_PanelDimensions([Lang_Trans("global_folder"), "pob hotkey"], fSize, wPoB, hPoB)
		LLK_PanelDimensions([Lang_Trans("global_tree", 2), Lang_Trans("global_save")], fSize, wTrees, hTrees)
		DDL := [Lang_Trans("global_none"), Lang_Trans("m_lvltracker_bandits"), Lang_Trans("m_lvltracker_bandits", 2), Lang_Trans("m_lvltracker_bandits", 3)]
		LLK_PanelDimensions(DDL, fSize, wDDL, hDDL)
		LLK_PanelDimensions([Lang_Trans("m_lvltracker_pagehotkeys"), Lang_Trans("global_save")], fSize, wHotkeys, h), wHotkeys -= 2, wHotkeys2 := Max(wHotkeys, 16*fWidth)
		While Mod(wHotkeys2, 2)
			wHotkeys2 += 1
	}

	If !IsObject(db.leveltracker)
		DB_Load("leveltracker")

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Button, % "ys Hidden hp Default gSettings_leveltracker2 HWNDhwnd w" settings.general.fWidth, ok
	vars.hwnd.settings.apply_button := hwnd, timer := settings.leveltracker.timer, fade := settings.leveltracker.fade

	Gui_Label(GUI, "Section xs gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_autotracking") " ", "settings_leveltracker auto tracking", "hwnd.settings.autotrack", slop,,, cButtons, settings.leveltracker.autotrack)

	If !vars.client.stream
	{
		Gui_Label(GUI, "ys gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_timer") " ", "settings_leveltracker timer", "hwnd.settings.timer", (!timer ? slop : [slop, 0, slop, 0]),,, cButtons, timer)
		If settings.leveltracker.timer
			Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_flash") " ", "settings_leveltracker timer flash", "hwnd.settings.timer_flash", [0, slop, 0, slop],,, cButtons, settings.leveltracker.timer_flash)
	}
	Gui_Label(GUI, "ys gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_fadeout") " ", "settings_leveltracker fade-timer", "hwnd.settings.fade", (!fade ? slop : [slop, 0, slop, 0]),,, cButtons, fade)

	If settings.leveltracker.fade
	{
		Gui_Label(GUI, "ys x+0 w" 2*fWidth,, "settings_leveltracker fade-timer|",,,,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s"settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack Center gSettings_leveltracker2 Limit1 Number HWNDhwnd", % !settings.leveltracker.fadetime ? 0 : Round(settings.leveltracker.fadetime/1000)
		Gui, %GUI%: Font, % "s"settings.general.fSize
		vars.hwnd.settings.fadetime := hwnd, Gui_AddTooltip(hwnd, "settings_leveltracker fade-timer|")

		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_fadeout", 2) " ", "settings_leveltracker fade mouse", "hwnd.settings.fade_hover", [0, slop, 0, slop],,, cButtons, settings.leveltracker.fade_hover)
	}

	Gui_Label(GUI, (fade ? "Section xs" : "ys") " gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_lvltips") " ", "settings_leveltracker recommendation", "hwnd.settings.recommend", slop,,, cButtons, settings.leveltracker.recommend)

	If !vars.client.stream && !vars.poe_version
		Gui_Label(GUI, (!fade ? "Section xs" : "ys") " gSettings_leveltracker2", " " Lang_Trans("m_lvltracker_gear") " ", "settings_leveltracker geartracker", "hwnd.settings.geartracker", slop,,, cButtons, settings.leveltracker.geartracker)

	line_break := (vars.poe_version && !settings.leveltracker.fade), hotkeys := settings.leveltracker.hotkeys
	Gui_Label(GUI, "Hidden Section " (line_break ? "xs" : "ys") " w" (hotkeys ? wHotkeys2 : wHotkeys) " Center cRed gSettings_leveltracker2", Lang_Trans("global_save"),, ["hwnd.settings.hotkeys_save", "_bar"], (!hotkeys ? 1 : [1, 1, 0, 0]),, "push FF0000", cButtons)
	Gui_Label(GUI, "xp yp w" (hotkeys ? wHotkeys2 : wHotkeys) " Center gSettings_leveltracker2", Lang_Trans("m_lvltracker_pagehotkeys"), "settings_leveltracker hotkeys enable", ["hwnd.settings.hotkeys_enable", "_bar"], (!hotkeys ? 1 : [1, 1, 0, 0]),,, cButtons, hotkeys)

	If settings.leveltracker.hotkeys
	{
		Gui_Label(GUI, "xs y+0 w" wHotkeys2//2,, "settings_leveltracker hotkeys",, [0, 0, slop, 0],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center cBlack HWNDhwnd1 gSettings_leveltracker2", % settings.leveltracker.hotkey_1
		Gui, %GUI%: Font, % "s" settings.general.fSize
		Gui_Label(GUI, "yp x+0 w" wHotkeys2//2,, "settings_leveltracker hotkeys|",, [0, 0, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center cBlack HWNDhwnd2 gSettings_leveltracker2", % settings.leveltracker.hotkey_2
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings.hotkey_1 := hwnd1, vars.hwnd.settings.hotkey_2 := hwnd2, Gui_AddTooltip(hwnd1, "settings_leveltracker hotkeys"), Gui_AddTooltip(hwnd2, "settings_leveltracker hotkeys|")
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " yp+" settings.general.fHeight + vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_lvltracker_guide")
	Gui, %GUI%: Font, norm



	files := [0, 0, 0, 0, 0, 0, 0, 0, 0], handle := ""
	Loop, Files, % "ini" vars.poe_version "\leveling guide*.ini"
		index := SubStr(StrReplace(A_LoopFileName, ".ini"), 0), index := IsNumber(index) ? index : 1, files[index] := 1, max_index := (index > max_index ? index : max_index)

	If max_index
		Gui_Label(GUI, "ys", " " Lang_Trans("lvltracker_editor_slot") " ", "settings_leveltracker guide info",, [slop, 0, slop, 0])

	Loop, % max_index
	{
		color := (!files[A_Index] ? " cLime" : (settings.leveltracker.profile = (A_Index = 1 ? "" : A_Index) ? " cLime" : "")), index := (A_Index = 1 ? "" : A_Index)
		If !files[A_Index]
			Gui, %GUI%: Font, % "bold s" settings.general.fSize + 6
		Gui_Label(GUI, "ys x+0 w" fHeight " h" fHeight - 2 " 0x200 Center gSettings_leveltracker2" color, files[A_Index] ? A_Index : "+", "settings_leveltracker profile " (files[A_Index] ? "select" : "create") . handle, "hwnd.settings.profile" index, (A_Index = 9 ? [0, slop, 0, slop] : 0),,, cButtons)
		If !files[A_Index]
			Gui, %GUI%: Font, % "norm s" settings.general.fSize
		handle .= "|"
	}

	If (max_index != 9)
	{
		If max_index
			Gui, %GUI%: Font, % "bold s" settings.general.fSize + 6
		Gui_Label(GUI, "ys x+" (max_index ? "0 w" fHeight : xMargin) " h" fHeight - 2 " 0x200 Center cLime gSettings_leveltracker2", (!max_index ? " " Lang_Trans("global_load") " " : "+"), "settings_leveltracker profile create" handle, "hwnd.settings.profile" max_index + 1, (!max_index ? slop : [0, slop, 0, slop]),,, cButtons)
		Gui, %GUI%: Font, % "norm s" settings.general.fSize
	}

	handle := "", bandits := ["none", "alira", "kraityn", "oak"], profile := settings.leveltracker.profile, files := 0, info := settings.leveltracker["guide" profile].info
	If max_index
	{
		custom := settings.leveltracker["guide" profile].info.custom, pob := vars.leveltracker["pob" profile].Count()
		If !vars.poe_version
			Gui_Label(GUI, "Section xs gSettings_leveltracker2", " " Lang_Trans("global_import") " ", "settings_leveltracker import", "hwnd.settings.import", slop,,, cButtons)

		Gui_Label(GUI, (vars.poe_version ? "Section xs" : "ys"), " " Lang_Trans("m_lvltracker_guide", 2) " ",,, [slop, 0, slop, 0])
		If vars.poe_version
			Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_import") " ", "settings_leveltracker import", "hwnd.settings.import",,,, cButtons)
		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_edit") " ", "settings_leveltracker editor", "hwnd.settings.editprofile",,,, cButtons)

		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_reset") " ", "settings_leveltracker reset" (custom ? " custom" : ""), "hwnd.settings.reset", [0, slop, 0, slop],, (custom ? "push FFFF00" : ""), cButtons)

		If !vars.poe_version
		{
			Gui_Label(GUI, "ys", " pob ", "settings_leveltracker pob info",, [slop, 0, slop, 0])
			Gui_Label(GUI, "ys x+0 " (pob ? "gSettings_leveltracker2" : "cYellow"), " " Lang_Trans("global_" (pob ? "show" : "none")) " ", "settings_leveltracker pob " (pob ? "preview" : "info|"), "hwnd.settings.pobpreview", [0, slop, 0, slop],,, (pob ? cButtons : cButtons2))

			current_bandit := LLK_HasVal(bandits, settings.leveltracker["guide" profile].info.bandit), current_bandit := Lang_Trans((current_bandit = 1 ? "global_none" : "m_lvltracker_bandits"), Max(1, current_bandit - 1))
			Gui_Label(GUI, "Section xs", " " Lang_Trans("m_lvltracker_bandit") " ",,, [slop, 0, slop, 0])
			Gui_Label(GUI, "ys x+0 w" wDDL " Center gSettings_leveltracker2 cLime", current_bandit, "settings_leveltracker bandit", "hwnd.settings.bandit", [0, slop, 0, slop],,, cButtons)
			vars.ddl.bandit := {"cHWND": vars.hwnd.settings.bandit, "current": current_bandit, "list": DDL.Clone(), "fSize": settings.general.fSize, "color": cButtons}

			Gui_Label(GUI, "ys", " " Lang_Trans("m_lvltracker_gemquests") " ",,, [slop, 0, slop, 0])
			If vars.leveltracker["pob" profile].gems.Count()
				custom_gems := (settings.leveltracker["guide" profile].info.gems && vars.leveltracker["PoB" profile].vendors.Count()), hidden := (settings.leveltracker["guide" profile].info.gems ? "" : " Hidden")
				, Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_enable") " ", "settings_leveltracker gems", "hwnd.settings.gems", (info.gems ? "" : [0, slop, 0, slop]),, (custom_gems ? "push FFFF00" : ""), cButtons, info.gems)
				, Gui_Label(GUI, "ys x+0 gSettings_leveltracker2" hidden, " " Lang_Trans("global_all") " ", "settings_leveltracker gems all", ["hwnd.settings.gems_all", "_bar"], [0, slop, 0, slop],,, cButtons, info.gems_all)
			Else Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_enable") " ", "settings_leveltracker gems all", "hwnd.settings.gems_all", [0, slop, 0, slop],,, cButtons, info.gems_all)
		}

		Gui_Label(GUI, "Section xs w" wQuests " Center", Lang_Trans("m_lvltracker_quests") " + " Lang_Trans("m_lvltracker_quests", 2),,, [1, 1, 0, 0], radius)
		Gui_Label(GUI, "xs y+0 w" wQuests " Center gSettings_leveltracker2", Lang_Trans("m_lvltracker_leaguestart"), "settings_leveltracker leaguestart", "hwnd.settings.leaguestart",,,, cButtons, info.leaguestart)
		Gui_Label(GUI, "xp y+0 w" wQuests " Center gSettings_leveltracker2", Lang_Trans("m_lvltracker_optionals"), "settings_leveltracker optionals", "hwnd.settings.optionals", [0, 0, 1, 1],,, cButtons, info.optionals)

		Settings_CharTracking("leveltracker")

		Gui, %GUI%: Font, underline bold
		Gui, %GUI%: Add, Text, % "xs x" x_anchor " y+" vars.settings.spacing " Section BackgroundTrans", % Lang_Trans("global_ui")
		Gui, %GUI%: Font, norm

		Gui_Label(GUI, "ys", " " Lang_Trans("global_design") " ",,, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_new") " ", "settings_themes new", "hwnd.settings.slop1",,,, cButtons, [settings.leveltracker.slop, "White"])
		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_old") " ", "settings_themes old", "hwnd.settings.slop0", [0, slop, 0, slop],,, cButtons, [!settings.leveltracker.slop, "White"])

		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_leveltracker2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_leveltracker2", settings.leveltracker.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_leveltracker2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

		Gui_Label(GUI, "ys", " " Lang_Trans("global_opacity",,, 1) " ",,, [slop, 0, slop, 0])
		Loop 5
			Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_leveltracker2", A_Index,, "hwnd.settings.opac_" A_Index, (A_Index = 5 ? [0, slop, 0, slop] : ""),,, cButtons, [(A_Index = settings.leveltracker.trans), "White"])

		If vars.poe_version
			Return
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "xs Section x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_lvltracker_poboverlays")
		Gui, %GUI%: Font, norm

		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_gem", 2) " ", "settings_leveltracker pobgems info",, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_toggle") " ", "settings_leveltracker pob gems", "hwnd.settings.pobgems", [0, slop, 0, slop],,, cButtons, settings.leveltracker.gemlinksToggle)
		If !(manual := settings.leveltracker.pobmanual)
			Gui_Label(GUI, "Hidden ys w" wTrees " Center gSettings_leveltracker2 cRed", Lang_Trans("global_save"),, ["hwnd.settings.tree_hotkey_save", "_bar"], [slop, 0, slop, 0],, "push FF0000", cButtons)

		Gui_Label(GUI, (manual ? "ys h" 2*fHeight - 2 " 0x200" : "xp yp w" wTrees " Center"), " " Lang_Trans("global_tree", 2) " ", "settings_leveltracker skilltree info",, [slop, 0, slop, 0], radius)
		If !manual
		{
			If FileExist("data\global\[leveltracker] tree" vars.poe_version " *.json")
				Gui_Label(GUI, "ys x+0 gSettings_leveltracker2", " " Lang_Trans("global_delete", 2) " ", "settings_leveltracker skilltree clear", "hwnd.settings.treeclear",,,, cButtons)
			Gui_Label(GUI, "ys x+0 w" 8*fWidth,, "settings_leveltracker tree hotkey",,,,, "0x50" cButtons)
			Gui, %GUI%: Font, % "s" settings.general.fSize - 4
			Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center gSettings_leveltracker2 cBlack HWNDhwnd", % settings.leveltracker.tree_hotkey
			vars.hwnd.settings.tree_hotkey := hwnd, Gui_AddTooltip(hwnd, "settings_leveltracker tree hotkey")
			Gui, %GUI%: Font, % "s" settings.general.fSize
		}
		Gui_Label(GUI, "ys x+0" (manual ? " w" wManual : "") " gSettings_leveltracker2", " " Lang_Trans("global_manual") " ", "settings_leveltracker pob manual", "hwnd.settings.pobmanual", (manual ? "" : [0, slop, 0, slop]),,, cButtons, manual)

		If manual
		{
			Gui_Label(GUI, "xp y+0 w" wManual " Center gSettings_leveltracker2", Lang_Trans("global_menu"), "settings_leveltracker screen-cap menu", "hwnd.settings.screencap",,,, cButtons)
			Gui_Label(GUI, "ys x+0 w" wPoB " Center gSettings_leveltracker2", "pob hotkey", "settings_leveltracker pob", "hwnd.settings.pob", [0, slop, 0, 0],,, cButtons, settings.leveltracker.pob)
			Gui_Label(GUI, "xp y+0 w" wPob " Center gSettings_leveltracker2", Lang_Trans("global_folder"), "settings_leveltracker folder", "hwnd.settings.folder", [0, 0, 0, slop],,, cButtons)
		}
	}
}

Settings_leveltracker2(cHWND := "")
{
	local
	global vars, settings, JSON, db

	If !IsObject(db.leveltracker)
		DB_Load("leveltracker")

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegexMatch(check, "i)font_|pobpreview|^profile|treeclear|^reset$")
	{
		KeyWait, LButton
		KeyWait, RButton
	}

	If (check = "enable")
	{
		timer := vars.leveltracker.timer
		IniWrite, % (settings.features.leveltracker := !settings.features.leveltracker), % "ini" vars.poe_version "\config.ini", features, enable leveling guide
		If !settings.features.leveltracker && IsNumber(timer.current_split) && (timer.current_split != timer.current_split0) ;save current timer state
			IniWrite, % (timer.current_split0 := timer.current_split), % "ini" vars.poe_version "\leveling tracker.ini", % "current run" settings.leveltracker.profile, time
		Leveltracker_Toggle("destroy"), LLK_Overlay(vars.hwnd.geartracker.main, "destroy")
		vars.leveltracker := "", vars.hwnd.Delete("leveltracker"), vars.hwnd.Delete("geartracker")
		If settings.features.leveltracker
			Init_leveltracker()
		Settings_menu("leveling tracker")

		If WinExist("ahk_id " vars.hwnd.radial.main)
			LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
	}
	Else If InStr(check, "slop")
	{
		If (settings.leveltracker.slop = (input := SubStr(check, 0)))
			Return
		IniWrite, % (settings.leveltracker.slop := input), % "ini" vars.poe_version "\leveling tracker.ini", settings, rounded corners
		GuiControl, % "+c" (settings.leveltracker.slop ? "Lime" : "White"), % vars.hwnd.settings.slop1
		GuiControl, % "movedraw", % vars.hwnd.settings.slop1
		GuiControl, % "+c" (settings.leveltracker.slop ? "White" : "Lime"), % vars.hwnd.settings.slop0
		GuiControl, % "movedraw", % vars.hwnd.settings.slop0
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
	}
	Else If (check = "timer")
	{
		timer := vars.leveltracker.timer
		IniWrite, % (settings.leveltracker.timer := !settings.leveltracker.timer), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable timer
		If !settings.leveltracker.timer && IsNumber(timer.current_split) && (timer.current_split != timer.current_split0)
			IniWrite, % (timer.current_split0 := timer.current_split), % "ini" vars.poe_version "\leveling tracker.ini", % "current run" settings.leveltracker.profile, time
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		vars.leveltracker.timer.pause := -1
		Settings_menu("leveling tracker")
	}
	Else If (check = "timer_flash")
	{
		IniWrite, % (settings.leveltracker.timer_flash := !settings.leveltracker.timer_flash), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable timer flashing
		GuiControl, % "+c" (settings.leveltracker.timer_flash ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "fade")
	{
		IniWrite, % (settings.leveltracker.fade := !settings.leveltracker.fade), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable fading
		If !settings.leveltracker.fade && LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		Settings_menu("leveling tracker")
	}
	Else If (check = "fadetime")
	{
		input := LLK_ControlGet(cHWND)
		IniWrite, % (settings.leveltracker.fadetime := (!input ? 0 : Round(input * 1000))), % "ini" vars.poe_version "\leveling tracker.ini", settings, fade-time
	}
	Else If (check = "fade_hover")
	{
		IniWrite, % (settings.leveltracker.fade_hover := !settings.leveltracker.fade_hover), % "ini" vars.poe_version "\leveling tracker.ini", settings, show on hover
		GuiControl, % "+c" (settings.leveltracker.fade_hover ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "geartracker")
	{
		IniWrite, % (settings.leveltracker.geartracker := !settings.leveltracker.geartracker), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable geartracker
		If settings.leveltracker.geartracker
			Geartracker_GUI("refresh")
		If WinExist("ahk_id " vars.hwnd.leveltracker.main)
			Leveltracker_Progress(1)
		GuiControl, % "+c" (settings.leveltracker.geartracker ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "recommend")
	{
		IniWrite, % (settings.leveltracker.recommend := !settings.leveltracker.recommend), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable level recommendations
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		GuiControl, % "+c" (settings.leveltracker.recommend ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "hotkeys_enable")
	{
		IniWrite, % (settings.leveltracker.hotkeys := !settings.leveltracker.hotkeys), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable page hotkeys
		settings.leveltracker.hotkey_01 := settings.leveltracker.hotkey_1, settings.leveltracker.hotkey_02 := settings.leveltracker.hotkey_2
		Leveltracker_Hotkeys("refresh"), Settings_menu("leveling tracker")
	}
	Else If (check = "tree_hotkey")
	{
		input := LLK_ControlGet(cHWND)
		If Blank(input) && !Blank(settings.leveltracker.tree_hotkey) || (input != settings.leveltracker.tree_hotkey)
		{
			GuiControl, % "-Hidden", % vars.hwnd.settings.tree_hotkey_save
			GuiControl, % "-Hidden", % vars.hwnd.settings.tree_hotkey_save_bar
			GuiControl, % "+cRed", % cHWND
			GuiControl, % "movedraw", % cHWND
		}
		Else
		{
			GuiControl, % "+Hidden", % vars.hwnd.settings.tree_hotkey_save
			GuiControl, % "+Hidden", % vars.hwnd.settings.tree_hotkey_save_bar
			GuiControl, % "+cBlack", % cHWND
			GuiControl, % "movedraw", % cHWND
		}
	}
	Else If (check = "tree_hotkey_save")
	{
		input := LLK_ControlGet(vars.hwnd.settings.tree_hotkey)
		If !Hotkeys_VK(input) && !Blank(input)
		{
			LLK_ToolTip(Lang_Trans("m_hotkeys_error"),,,,, "Red")
			Return
		}
		Hotkey, If, vars.leveltracker.skilltree_schematics.GUI && WinActive("ahk_group poe_ahk_window")
		If !Blank(settings.leveltracker.tree_hotkey)
			Hotkey, % "~" Hotkeys_Convert(settings.leveltracker.tree_hotkey), Hotkeys_ESC, Off
		If !Blank(input)
			Hotkey, % "~" Hotkeys_Convert(input), Hotkeys_ESC, On
		IniWrite, % """" (settings.leveltracker.tree_hotkey := input) """", % "ini" vars.poe_version "\leveling tracker.ini", settings, tree hotkey
		GuiControl, % "+Hidden", % vars.hwnd.settings.tree_hotkey_save
		GuiControl, % "movedraw", % vars.hwnd.settings.tree_hotkey_save
	}
	Else If (check = "autotrack")
	{
		IniWrite, % (settings.leveltracker.autotrack := !settings.leveltracker.autotrack), % "ini" vars.poe_version "\leveling tracker.ini", Settings, autotrack
		GuiControl, % "+c" (settings.leveltracker.autotrack ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If InStr(check, "hotkey_")
	{
		GuiControl, % "+c" (LLK_ControlGet(cHWND) != settings.leveltracker[check] ? "Red" : "Black"), % cHWND
		GuiControl, movedraw, % cHWND
		modified := (LLK_ControlGet(vars.hwnd.settings.hotkey_1) != settings.leveltracker.hotkey_1 || LLK_ControlGet(vars.hwnd.settings.hotkey_2) != settings.leveltracker.hotkey_2)
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkeys_save
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkeys_save_bar
		If vars.linux
		{
			GuiControl, % (modified ? "+" : "-") "Hidden", % vars.hwnd.settings.hotkeys_enable
			GuiControl, % (modified ? "+" : "-") "Hidden", % vars.hwnd.settings.hotkeys_enable_bar
		}
	}
	Else If (check = "hotkeys_save")
	{
		For outer in [1, 2]
		{
			input%outer% := input := LLK_ControlGet(vars.hwnd.settings["hotkey_" outer])
			If (StrLen(input%outer%) > 1)
				Loop, Parse, % "^!+#"
					input := (A_Index = 1 ? input%outer% : input), input := StrReplace(input, A_LoopField)

			If !Hotkeys_VK(input) || (input1 = input2)
			{
				WinGetPos, x, y, w, h, % "ahk_id " vars.hwnd.settings["hotkey_" outer]
				LLK_ToolTip(Lang_Trans("m_hotkeys_error"), 1.5, x, y + h - 1,, "Red")
				Return
			}
		}
		
		settings.leveltracker.hotkey_01 := settings.leveltracker.hotkey_1, settings.leveltracker.hotkey_02 := settings.leveltracker.hotkey_2
		Loop 2
			IniWrite, % (settings.leveltracker["hotkey_" A_Index] := input%A_Index%), % "ini" vars.poe_version "\leveling tracker.ini", settings, % "hotkey " A_Index
		Leveltracker_Hotkeys("refresh")

		GuiControl, +cBlack, % vars.hwnd.settings.hotkey_1
		GuiControl, +cBlack, % vars.hwnd.settings.hotkey_2
		GuiControl, movedraw, % vars.hwnd.settings.hotkey_1
		GuiControl, movedraw, % vars.hwnd.settings.hotkey_2
		GuiControl, +Hidden, % vars.hwnd.settings.hotkeys_save
		GuiControl, +Hidden, % vars.hwnd.settings.hotkeys_save_bar
		If vars.linux
		{
			GuiControl, -Hidden, % vars.hwnd.settings.hotkeys_enable
			GuiControl, -Hidden, % vars.hwnd.settings.hotkeys_enable_bar
		}
	}
	Else If (check = "treeclear")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.treeclear_bar, "LButton",,, 500, "Red", vars.settings.cButtons)
		{
			For index, version in db.leveltracker.trees.supported
			{
				FileDelete, % "data\global\[leveltracker] tree" vars.poe_version " " version ".json"
				db.leveltracker.trees.Delete(version)
			}
			Settings_menu("leveling tracker")
			LLK_ToolTip(Lang_Trans("global_success"), 1,,,, "Lime")
			Return
		}
	}
	Else If (check = "pobgems")
	{
		IniWrite, % (settings.leveltracker.gemlinksToggle := !settings.leveltracker.gemlinksToggle), % "ini" vars.poe_version "\leveling tracker.ini", settings, toggle gem-links
		GuiControl, % "+c" settings.general["c" (settings.leveltracker.gemlinksToggle ? "Enabled" : "Disabled")], % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "pobmanual")
	{
		IniWrite, % (settings.leveltracker.pobmanual := !settings.leveltracker.pobmanual), % "ini" vars.poe_version "\leveling tracker.ini", settings, manual pob-screencap
		Settings_menu("leveling tracker")
	}
	Else If (check = "pob")
	{
		IniWrite, % (settings.leveltracker.pob := !settings.leveltracker.pob), % "ini" vars.poe_version "\leveling tracker.ini", settings, enable pob-screencap
		GuiControl, % "+c" settings.general["c" (settings.leveltracker.pob ? "Enabled" : "Disabled")], % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "screencap")
		LLK_Overlay(vars.hwnd.settings.main, "hide"), Leveltracker_ScreencapMenu()
	Else If (check = "folder")
		Run, % "explore img\GUI\skill-tree" settings.leveltracker.profile "\"
	Else If InStr(check, "editprofile")
		Leveltracker_GuideEditor("profile#" settings.leveltracker.profile), LLK_Overlay(vars.hwnd.settings.main, "hide")
	Else If InStr(check, "profile")
	{
		target_profile := IsNumber(SubStr(check, 0)) ? SubStr(check, 0) : ""
		If (vars.system.click = 2) && FileExist("ini" vars.poe_version "\leveling guide" target_profile ".ini") && LLK_Progress(vars.hwnd.settings["profile" target_profile "_bar"], "RButton",,, 500, "Red", vars.settings.cButtons)
		{
			FileDelete, % "ini" vars.poe_version "\leveling guide" target_profile ".ini"
			IniDelete, % "ini" vars.poe_version "\search-strings.ini", hideout lilly, % "00-PoB gems: slot " (!target_profile ? "1" : target_profile)
			IniDelete, % "ini" vars.poe_version "\leveling tracker.ini", % "current run" target_profile
			If vars.searchstrings.list["hideout lilly"]
				Init_searchstrings()

			If (settings.leveltracker.profile = target_profile)
			{
				Leveltracker_Toggle("destroy"), vars.hwnd.leveltracker.main := ""
				vars.leveltracker.timer := {}
				Loop, Files, % "ini" vars.poe_version "\leveling guide*.ini"
				{
					new_file := SubStr(StrReplace(A_LoopFileName, ".ini"), 0), new_file := IsNumber(new_file) ? new_file : ""
					Break
				}
				IniWrite, % (settings.leveltracker.profile := new_file), % "ini" vars.poe_version "\leveling tracker.ini", Settings, profile
				Init_leveltracker(), Leveltracker_Load()
			}
			Else vars.leveltracker.characters.Delete((target_profile ? target_profile : 1))
			Settings_menu("leveling tracker")
			Return
		}
		Else If (vars.system.click = 2)
			Return
		KeyWait, LButton
		KeyWait, RButton
		If (settings.leveltracker.profile = target_profile) && FileExist("ini" vars.poe_version "\leveling guide" target_profile ".ini")
			Return
		If !FileExist("ini" vars.poe_version "\leveling guide" target_profile ".ini")
		{
			Leveltracker_GuideEditor("default#" target_profile)
			Return
		}
		GuiControl, +cWhite, % vars.hwnd.settings["profile" settings.leveltracker.profile]
		GuiControl, movedraw, % vars.hwnd.settings["profile" settings.leveltracker.profile]
		timer := vars.leveltracker.timer
		If IsNumber(timer.current_split) && (timer.current_split != timer.current_split0)
			IniWrite, % (timer.current_split0 := timer.current_split), % "ini" vars.poe_version "\leveling tracker.ini", % "current run" settings.leveltracker.profile, time
		settings.leveltracker.profile := target_profile, vars.leveltracker.timer.pause := -1
		IniWrite, % settings.leveltracker.profile, % "ini" vars.poe_version "\leveling tracker.ini", Settings, profile

		If vars.leveltracker.skilltree_schematics.GUI
			Leveltracker_PobSkilltree("close")
		Init_leveltracker(), Leveltracker_Load()

		If LLK_Overlay(vars.hwnd.leveltracker.main, "check") && vars.leveltracker.guide.import.Count()
			Leveltracker_Progress(1)
		Else Leveltracker_Toggle("destroy"), vars.hwnd.leveltracker.main := ""
		Settings_menu("leveling tracker")
	}
	Else If InStr(check, "import")
	{
		profile := settings.leveltracker.profile
		If vars.leveltracker.skilltree_schematics.GUI
			Leveltracker_PobSkilltree("close")
		If Leveltracker_Import(IsNumber(profile) ? profile : "")
			LLK_ToolTip(Lang_Trans("global_success"),,,,, "Lime")
	}
	Else If InStr(check, "loaddefault")
		Leveltracker_GuideEditor("default#" settings.leveltracker.profile)
	Else If InStr(check, "reset") && !InStr(check, "font")
	{
		profile := settings.leveltracker.profile
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.resetbar, "LButton",,, 500, "Red", vars.settings.cButtons,, (settings.leveltracker["guide" profile].info.custom ? "FF8000" : vars.settings.cButtons2))
			Leveltracker_ProgressReset(settings.leveltracker.profile)
		Else Return
	}
	Else If InStr(check, "pobpreview")
	{
		profile := settings.leveltracker.profile, info := vars.leveltracker["pob" profile]
		If (vars.system.click = 2) && LLK_Progress(vars.hwnd.settings[check "_bar"], "RButton",,, 500, "Red", vars.settings.cButtons)
		{
			If vars.leveltracker.skilltree_schematics.GUI
				Leveltracker_PobSkilltree("close")
			IniDelete, % "ini" vars.poe_version "\leveling guide" profile ".ini", PoB
			IniDelete, % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, gems
			IniWrite, 0, % "ini" vars.poe_version "\leveling guide" profile ".ini", Progress, pages
			Init_leveltracker(), Leveltracker_Load()
			IniDelete, % "ini" vars.poe_version "\search-strings.ini", hideout lilly, % "00-PoB gems: slot " (!profile ? "1" : profile)
			Init_searchstrings()
			If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
				Leveltracker_Progress(1)
			Settings_menu("leveling tracker")
			Return
		}
		Else If (vars.system.click = 2)
			Return
		For index, val in info.ascendancies
			ascendancy .= (!ascendancy ? "" : ", ") val
		text := "class: " info.class "`nascendancy: " ascendancy (!vars.poe_version ? "`nbandit: " info.bandit : "") "`nskill-sets: " info.gems.Count() "`nskill-trees: " info.trees.Count()
		LLK_ToolTip(text, 0,,, "pobtooltip")
		KeyWait, LButton
		LLK_Overlay(vars.hwnd.tooltip_pobtooltip, "destroy")
	}
	Else If (check = "leaguestart")
	{
		profile := settings.leveltracker.profile
		IniWrite, % (input := settings.leveltracker["guide" profile].info.leaguestart := !settings.leveltracker["guide" profile].info.leaguestart), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, leaguestart
		IniWrite, 0, % "ini" vars.poe_version "\leveling guide" profile ".ini", Progress, pages

		If input
			IniWrite, % (settings.leveltracker["guide" profile].info.gems := 1), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, gems
		Settings_menu("leveling tracker")
		Leveltracker_Load()
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
	}
	Else If (check = "optionals")
	{
		profile := settings.leveltracker.profile
		IniWrite, % (input := settings.leveltracker["guide" profile].info.optionals := !settings.leveltracker["guide" profile].info.optionals), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, optionals
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		GuiControl, % "+c" (input ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "gems")
	{
		profile := settings.leveltracker.profile
		If (vars.system.click = 2)
		{
			If !settings.leveltracker["guide" profile].info.gems
				Return
			LLK_Overlay(vars.hwnd.settings.main, "hide")
			Leveltracker_GemPickups()
			Return
		}
		If settings.leveltracker["guide" profile].info.leaguestart
			Return
		IniWrite, % (input := settings.leveltracker["guide" profile].info.gems := !settings.leveltracker["guide" profile].info.gems), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, gems
		If !input
			IniWrite, % (settings.leveltracker["guide" profile].info.gems_all := 0), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, gems_all
		IniWrite, 0, % "ini" vars.poe_version "\leveling guide" profile ".ini", Progress, pages
		Leveltracker_Load()
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		Settings_menu()
	}
	Else If (check = "gems_all")
	{
		profile := settings.leveltracker.profile
		IniWrite, % (input := settings.leveltracker["guide" profile].info.gems_all := !settings.leveltracker["guide" profile].info.gems_all), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, gems_all
		IniWrite, 0, % "ini" vars.poe_version "\leveling guide" profile ".ini", Progress, pages
		Leveltracker_Load()
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
		GuiControl, % "+c" (input ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "bandit")
	{
		bandits := ["none", "alira", "kraityn", "oak"], profile := settings.leveltracker.profile
		If Blank(input := Gui_DropDownList(vars.ddl.bandit, LLK_WinGetPos(cHWND, "array"), "Center", 1, "Center")) || IsObject(input) && Blank(input.1 . input.2)
			Return
		IniWrite, % (settings.leveltracker["guide" profile].info.bandit := bandits[input.2]), % "ini" vars.poe_version "\leveling guide" profile ".ini", Info, bandit
		IniWrite, 0, % "ini" vars.poe_version "\leveling guide" profile ".ini", Progress, pages
		Leveltracker_Load(), vars.ddl.bandit.current := input.1
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress(1)
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "minus") && (settings.leveltracker.fSize > 6)
				settings.leveltracker.fSize -= 1
			Else If (control = "reset")
				settings.leveltracker.fSize := settings.general.fSize
			Else If (control = "plus")
				settings.leveltracker.fSize += 1
			GuiControl, text, % vars.hwnd.settings.font_reset, % settings.leveltracker.fSize
			Sleep 150
		}
		IniWrite, % settings.leveltracker.fSize, % "ini" vars.poe_version "\leveling tracker.ini", settings, font-size
		LLK_FontDimensions(settings.leveltracker.fSize, height, width), settings.leveltracker.fHeight := height, settings.leveltracker.fWidth := width, settings.leveltracker.radius := Ceil((height - 2)/3)
		LLK_FontDimensions(settings.leveltracker.fSize - 2, height, width), settings.leveltracker.fHeight2 := height, settings.leveltracker.fWidth2 := width, settings.leveltracker.radius2 := Ceil((height - 2)/3)
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker()
		If WinExist("ahk_id "vars.hwnd.geartracker.main)
			Geartracker_GUI()
	}
	Else If InStr(check, "opac_")
	{
		GuiControl, +cWhite, % vars.hwnd.settings["opac_" settings.leveltracker.trans]
		GuiControl, movedraw, % vars.hwnd.settings["opac_" settings.leveltracker.trans]
		settings.leveltracker.trans := control
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker()
		IniWrite, % settings.leveltracker.trans, % "ini" vars.poe_version "\leveling tracker.ini", settings, transparency
		GuiControl, +cLime, % vars.hwnd.settings["opac_" control]
		GuiControl, movedraw, % vars.hwnd.settings["opac_" control]
	}
	Else LLK_ToolTip("no action")
}

Settings_lootfilter()
{
	local
	global vars, settings
	static fSize, wALT, wSize

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, notify := settings.lootfilter.notify, fWidth := settings.general.fWidth
	fHeight := settings.general.fHeight

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_lootfilter2", " " Lang_Trans("global_enable") " ", "settings_lootfilter enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.lootfilter)

	If settings.features.lootfilter && vars.help.settings["recentchanges filterspoon"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges filterspoon",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/FilterSpoon"}
	If !settings.features.lootfilter
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_ctrl"), Lang_Trans("global_alt")], fSize, wALT, hALT)
		LLK_PanelDimensions([Lang_Trans("global_size"), Lang_Trans("global_opacity",,, 1), Lang_Trans("global_volume"), Lang_Trans("global_sound", 2)], fSize, wSize, hSize)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("m_cheat_modifier",,, 1) " ",,, [slop, 0, slop, 0])
	For index, val in ["ctrl", "alt"]
		Gui_Label(GUI, "ys x+0 w" wALT " Center gSettings_lootfilter2", Lang_Trans("global_" val), "settings_lootfilter modifier keys" (index = 2 ? "|" : ""), "hwnd.settings.modifierkey_" val
			, [0, (index = 2 && slop), 0, (index = 2 && slop)],,, cButtons, [(settings.lootfilter.modifier_key = val), "White"])

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_lootfilter2", " " Lang_Trans("global_notification") " ", "settings_lootfilter notification", "hwnd.settings.notify", [0, !notify, 0, !notify],,, cButtons, notify)
	If notify
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_lootfilter2", notify, "settings_slider general", "hwnd.settings.notify_hours", [0, slop, 0, slop],,, cButtons)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_lootfilter2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_lootfilter2", settings.lootfilter.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_lootfilter2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "ys", " " Lang_Trans("m_lootfilter_colors",,, 1) " ", "settings_lootfilter colors",, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_lootfilter2",, "settings_generic color", "hwnd.settings.color_background",,, "push 000000", settings.lootfilter.color_background)
	Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_lootfilter2",, "settings_generic color|", "hwnd.settings.color_accent", [0, slop, 0, slop],, "push 000000", settings.lootfilter.color_accent)

	If !settings.lootfilter.active_filter || !vars.lootfilter.filters_list.Count()
	{
		vars.lootfilter.settings_waiting := 1
		Return
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_lootfilter_tester")
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Pic, % "ys hp w-1 HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.global.help
	vars.hwnd.help_tooltips["settings_lootfilter filter-tester"] := hwnd, dimensions := []

	For index, val in ["wisdom", "transmute", "aug", "whetstone", "scrap"]
	{
		If !vars.pics.settings_lootfilter[val]
			vars.pics.settings_lootfilter[val] :=LLK_ImageCache("img\GUI\currency\" val . vars.poe_version ".png",, settings.general.fHeight)
		Gui, %GUI%: Add, Pic, % (index = 1 ? "x+" vars.settings.spacing : "x+0") " ys BackgroundTrans", % "HBitmap:*" vars.pics.settings_lootfilter[val]
	}

	If !vars.lootfilter_tester.Count()
		vars.lootfilter_tester := {"opacity": "maximum", "size": "maximum", "volume": "maximum", "sound": 1}
	tester := vars.lootfilter_tester, types := ["size", "opacity", "volume"]

	For outer, type in types
	{
		Gui_Label(GUI, "Section xs w" wSize " Center", Lang_Trans("global_" type,,, 1),,, [slop, 0, slop, 0])
		For key, val in {"i": "minimum", "ii": "medium", "iii": "maximum"}
			Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_lootfilter2", key, "settings_lootfilter filter-tester presets" handle, "hwnd.settings." type "preset_" val,,,, cButtons, [(val = vars.lootfilter_tester[type]), "White"])
			, handle .= "|"

		Gui_Label(GUI, "ys x+0 w" 4*fWidth " Center gSettings_lootfilter2", settings.lootfilter[type "_" tester[type]], "settings_slider general|" handle2, "hwnd.settings." type "value",,,, cButtons)
		Gui_Label(GUI, "ys x+0 gSettings_lootfilter2", " " Lang_Trans("global_reset") " ",, "hwnd.settings.reset_" type, [0, slop, 0, slop],,, cButtons), handle2 .= "|"
	}

	cReset := LLK_ControlGetPos(vars.hwnd.settings["reset_" type]), DDL := []
	If !settings.lootfilter.sound_tags.HasKey(tester.sound)
		vars.lootfilter_tester.sound := LLK_HasVal(settings.lootfilter.sound_tags, tester.sound)
	vars.lootfilter_tester.sound_index := settings.lootfilter.sound_tags[tester.sound]

	For outer in [1, 2]
		For key, val in settings.lootfilter.sound_tags
			If (outer = 1) && !IsNumber(key) || (outer = 2) && IsNumber(key)
				DDL.Push(key)

	Gui_Label(GUI, "Section xs w" wSize " Center", Lang_Trans("global_sound", 2),,, [slop, 0, slop, 0])
	LLK_PanelDimensions(DDL, fSize, wDDL, hDDL)

	Gui_Label(GUI, "ys x+0 w" wDDL " Center gSettings_lootfilter2 cLime", vars.lootfilter_tester.sound, "settings_lootfilter filter-tester sound pick", "hwnd.settings.sound_pick",,,, cButtons)
	vars.ddl.sound_pick := {"cHWND": vars.hwnd.settings.sound_pick, "current": vars.lootfilter_tester.sound, "fSize": fSize, "list": DDL.Clone(), "color": cButtons}, cDDL := LLK_ControlGetPos(vars.hwnd.settings.sound_pick)

	Gui_Label(GUI, "ys x+0 w" cReset.xMax - cDDL.xMax,, "settings_lootfilter filter-tester sound tags",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Limit16 cBlack gSettings_lootfilter2 HWNDhwnd1", % (IsNumber(vars.lootfilter_tester.sound) ? "" : vars.lootfilter_tester.sound)
	Gui, %GUI%: Add, Button, % "xp hp Hidden Default gSettings_lootfilter2 HWNDhwnd2", a
	vars.hwnd.settings.sound_tag := hwnd1, vars.hwnd.settings.sound_ok := hwnd2, Gui_AddTooltip(hwnd1, "settings_lootfilter filter-tester sound tags")

	Gui, %GUI%: Font, % "s" settings.general.fSize
	Gui_Label(GUI, "Section xs y+" vars.settings.spacing " gSettings_lootfilter2", " " Lang_Trans("global_test") " ", "settings_lootfilter filter-tester apply", "hwnd.settings.tester_test", [slop, 0, slop, 0],,, cButtons)
	Gui_Label(GUI, "ys x+0 gSettings_lootfilter2", " " Lang_Trans("global_restore") " ", "settings_lootfilter filter-tester restore", "hwnd.settings.tester_restore", [0, slop, 0, slop],,, cButtons)

	vars.lootfilter.settings_waiting := 0
}

Settings_lootfilter2(cHWND := "")
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegExMatch(check, "i)font_|notify_hours|value$")
	{
		KeyWait, LButton
		KeyWait, RButton
	}
	If (check = "sound_pick")
	{
		If Blank(input := Gui_DropDownList(vars.ddl[check], LLK_WinGetPos(cHWND, "array")))
			Return
		vars.ddl.sound_pick.current := vars.lootfilter_tester.sound := input, vars.lootfilter_tester.sound_index := settings.lootfilter.sound_tags[input], check := "tester_test", control := "test"
		GuiControl,, % vars.hwnd.settings.sound_tag, % (IsNumber(input) ? "" : input)
	}
	Switch
	{
		Case (check = "enable"):
		IniWrite, % (settings.features.lootfilter := !settings.features.lootfilter), % "ini" vars.poe_version "\config.ini", features, enable filterspoon
		If !settings.features.lootfilter && WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor("close")
		Settings_menu("filterspoon")
		;######################################################
		Case (check = "notify"):
		If (vars.system.click = 2)
		{
			Settings_menu("notifications")
			Return
		}
		IniWrite, % (settings.lootfilter.notify := (settings.lootfilter.notify ? 0 : 8)), % "ini" vars.poe_version "\lootfilter.ini", settings, sync notification
		Settings_menu("filterspoon")
		;######################################################
		Case (check = "notify_hours"):
		input := Gui_Slider(cHWND, [4, settings.lootfilter.notify, 48], 10)
		IniWrite, % (settings.lootfilter.notify := input), % "ini" vars.poe_version "\lootfilter.ini", settings, sync notification
		;######################################################
		Case InStr(check, "modifierkey_"):
		IniWrite, % (settings.lootfilter.modifier_key := control), % "ini" vars.poe_version "\lootfilter.ini", settings, modifier key
		GuiControl, +cLime, % cHWND
		GuiControl, movedraw, % cHWND
		GuiControl, +cWhite, % vars.hwnd.settings["modifierkey_" (control = "ctrl" ? "alt" : "ctrl")]
		GuiControl, movedraw, % vars.hwnd.settings["modifierkey_" (control = "ctrl" ? "alt" : "ctrl")]
		;######################################################
		Case InStr(check, "font_"):
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.lootfilter.fSize := settings.general.fSize
			Else settings.lootfilter.fSize += (control = "minus" && settings.lootfilter.fSize > 6 ? -1 : (control = "plus" ? 1 : 0))
			GuiControl, text, % vars.hwnd.settings.font_reset, % settings.lootfilter.fSize
			Sleep 150
		}
		IniWrite, % settings.lootfilter.fSize, % "ini" vars.poe_version "\lootfilter.ini", settings, font-size
		LLK_FontDimensions(settings.lootfilter.fSize, height, width), settings.lootfilter.fWidth := width, settings.lootfilter.fHeight := height
		LLK_FontDimensions(settings.lootfilter.fSize - 2, height, width), settings.lootfilter.fWidth2 := width, settings.lootfilter.fHeight2 := height
		If WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor()
		;######################################################
		Case InStr(check, "color_"):
		If (vars.system.click = 2)
			RGB := settings.lootfilter["color_" control "_default"]
		Else RGB := RGB_Picker(settings.lootfilter["color_" control])

		If Blank(RGB)
			Return
		settings.lootfilter["color_" control] := RGB
		IniWrite, % """" (vars.system.click = 2 ? "" : RGB) """", % "ini" vars.poe_version "\lootfilter.ini", UI, % control " color"
		Settings_menu("filterspoon")
		If WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor()
		;######################################################
		Case InStr(check, "preset_"):
		type := SubStr(check, 1, InStr(check, "preset_") - 1)
		For key, hwnd in vars.hwnd.settings
			If InStr(key, type "preset_")
			{
				GuiControl, % "+c" (InStr(key, control) ? "Lime" : "White"), % hwnd
				GuiControl, % "movedraw", % hwnd
			}
		vars.lootfilter_tester[type] := control
		GuiControl,, % vars.hwnd.settings[type "value"], % settings.lootfilter[type "_" control]
		;######################################################
		Case InStr(check, "value"):
		type := SubStr(check, 1, InStr(check, "value") - 1), ranges := {"size": [10, 45], "opacity": [50, 255], "volume": [0, 300]}, ranges[type].InsertAt(2, settings.lootfilter[type "_" vars.lootfilter_tester[type]])
		increments := {"size": 1, "opacity": 5, "volume": 10}
		input := Gui_Slider(cHWND, ranges[type], (type = "size" ? 10 : 15),, increments[type])
		If (input = settings.lootfilter[type "_" vars.lootfilter_tester[type]])
			Return
		IniWrite, % (settings.lootfilter[type "_" vars.lootfilter_tester[type]] := input), % "ini" vars.poe_version "\lootfilter.ini", UI, % vars.lootfilter_tester[type] " " type
		If WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor()
		ControlFocus,, % "ahk_id " vars.hwnd.settings.enable
		;######################################################
		Case InStr(check, "reset_"):
		For index, val in ["minimum", "medium", "maximum"]
			IniWrite, % (settings.lootfilter[control "_" val] := settings.lootfilter.defaults[control][val]), % "ini" vars.poe_version "\lootfilter.ini", UI, % val " " control
		Settings_menu("filterspoon")
		;######################################################
		Case (check = "sound_tag"):
		input := LLK_ControlGet(cHWND)
		If !Blank(input)
		{
			GuiControl, % "+c" (input != LLK_HasVal(settings.lootfilter.sound_tags, vars.lootfilter_tester.sound_index) ? "Red" : "Black"), % vars.hwnd.settings.sound_tag
			GuiControl, % "movedraw", % vars.hwnd.settings.sound_tag
		}
		;######################################################
		Case (check = "sound_ok"):
		input := LLK_ControlGet(vars.hwnd.settings.sound_tag)
		If IsNumber(input)
		{
			LLK_ToolTip(Lang_Trans("global_errorname", 2),,,,, "Red")
			Return
		}
		input := (Blank(input) ? vars.lootfilter_tester.sound_index : input)
		settings.lootfilter.sound_tags.Delete(vars.lootfilter_tester.sound), settings.lootfilter.sound_tags[input] := vars.lootfilter_tester.sound_index
		IniWrite, % """" input """", % "ini" vars.poe_version "\lootfilter.ini", sounds, % vars.lootfilter_tester.sound_index
		vars.lootfilter_tester.sound := input, Settings_menu("filterspoon")
		If vars.hwnd.lootfilter.main && WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor()
		;######################################################
		Case InStr(check, "tester_"):
			If (control = "test")
				Lootfilter_TesterDump(), vars.lootfilter.tester_applied := 1
			Else
			{
				vars.lootfilter.tester_applied := 0
				GuiControl, % "+cWhite", % vars.hwnd.settings.tester_restore
				GuiControl, % "+c" vars.settings.cButtons " +Background" vars.settings.cButtons2, % vars.hwnd.settings.tester_restore_bar
			}
			Clipboard := "/itemfilter " (control = "test" || vars.lootfilter.modifications["profile" settings.lootfilter.profile].Count() > 1 ? "FilterSpoon" (control = "test" ? "_tester" : "") : settings.lootfilter.active_filter)
			WinActivate, % "ahk_id " vars.hwnd.poe_client
			WinWaitActive, % "ahk_id " vars.hwnd.poe_client,, 2
			If ErrorLevel
			{
				LLK_ToolTip(Lang_Trans("global_errorpaste"), 2,,,, "Red")
				Return
			}
			SendInput, {ENTER}
			Sleep, 100
			SendInput, ^{a}^{v}{ENTER}
		;######################################################
		Case check:
			LLK_ToolTip("no action")
			Return
	}
}

Settings_macros()
{
	local
	global vars, settings
	static sMenu, fSize, wHotkey, wHeader

	If (fSize != settings.general.fSize) || (settings.macros.sMenu != sMenu)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_hotkey",,, 1), Lang_Trans("global_save")], fSize, wHotkey, hHotkey)
		LLK_PanelDimensions([Lang_Trans("m_macros_fasttravel"), Lang_Trans("m_macros_custom")], fSize, wHeader, hHeader,,, 0,,, "underline bold")
		For key, hbm in vars.pics.settings_macros
			DeleteObject(hbm)
		vars.pics.settings_macros := {}, sMenu := settings.macros.sMenu
	}

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, margin := vars.settings.xMargin, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth
	fHeight := settings.general.fHeight, radius := settings.general.radius

	If (changes := vars.help.settings["recentchanges chat macros"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges chat macros",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",,,,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Chat-Macros"}
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",,,,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " poe.wiki ", "settings_website||",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://www.poe" StrReplace(vars.poe_version, " ") "wiki.net/wiki/Chat#Commands"

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys", " " Lang_Trans("m_general_menuwidget",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_macros2", "–", "settings_font-size", "hwnd.settings.widget_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_macros2", settings.macros.sMenu, "settings_font-size|", "hwnd.settings.widget_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_macros2", "+", "settings_font-size||", "hwnd.settings.widget_plus", [0, slop, 0, slop],,, cButtons)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " h" settings.general.fHeight " BackgroundTrans", % Lang_Trans("m_macros_fasttravel")
	Gui, %GUI%: Font, norm

	xPos := x_anchor + 2*settings.general.fWidth + Max(wHeader, 2*settings.general.fWidth + Round(settings.general.fWidth * 3.2 * 4.5))
	Gui_Label(GUI, "Hidden ys x" xPos " w" wHotkey " Center gSettings_macros2 cRed", Lang_Trans("global_save"),, ["hwnd.settings.hotkeysave_fasttravel", "_bar"], [slop, 0, slop, 0],, "push FF0000", cButtons)
	Gui_Label(GUI, "xp yp w" wHotkey " Center", Lang_Trans("global_hotkey",,, 1), "settings_macros fast-travel", ["hwnd.settings.hotkeylabel_fasttravel", "_bar"], [slop, 0, slop, 0])

	Gui_Label(GUI, "ys x+0 w" 6*fWidth,, "settings_macros hotkeys",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 4
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd gSettings_macros2 cBlack", % settings.macros.hotkey_fasttravel
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.hotkey_fasttravel := hwnd, Gui_AddTooltip(hwnd, "settings_macros hotkeys")

	height := Round(settings.general.fWidth * 3.2) + 4
	For index, travel in vars.macros.fasttravels
	{
		If !vars.pics.settings_macros[travel]
			vars.pics.settings_macros[travel] := Gui_BackgroundPanel([0, height, height], 1,,,, "img\GUI\radial menu\" travel ".png")
			vars.pics.settings_macros[travel "2"] := Gui_BackgroundPanel([0, height, height], 1,, "push FFFF00",, "img\GUI\radial menu\" travel ".png")
		Gui, %GUI%: Add, Pic, % (settings.macros[travel] ? "Hidden " : "") . (index = 1 ? "Section xs" : "ys x+" fWidth/2) " BackgroundTrans gSettings_macros2 HWNDhwnd", % "HBitmap:*" vars.pics.settings_macros[travel]
		Gui, %GUI%: Add, Pic, % (settings.macros[travel] ? "" : "Hidden ") "xp yp BackgroundTrans gSettings_macros2 HWNDhwnd1", % "HBitmap:*" vars.pics.settings_macros[travel "2"]
		vars.hwnd.settings["fasttravel_" travel] := vars.hwnd.help_tooltips["settings_macros " travel] := hwnd, vars.hwnd.settings["fasttravel_" travel "2"] := vars.hwnd.help_tooltips["settings_macros " travel "|"] := hwnd1
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+"vars.settings.spacing " h" settings.general.fHeight " HWNDhwnd BackgroundTrans", % Lang_Trans("m_macros_custom")
	vars.hwnd.settings.header_custom := hwnd
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Hidden xp yp wp Center gSettings_macros2 cRed", " " Lang_Trans("global_save") " ",, ["hwnd.settings.custommacros_save", "_bar"], slop,, "push FF0000")

	Gui_Label(GUI, "Hidden ys x" xPos " w" wHotkey " Center gSettings_macros2 cRed", Lang_Trans("global_save"),, ["hwnd.settings.hotkeysave_custommacros", "_bar"], [slop, 0, slop, 0],, "push FF0000", cButtons)
	Gui_Label(GUI, "xp yp w" wHotkey " Center", Lang_Trans("global_hotkey",,, 1), "settings_macros custom", ["hwnd.settings.hotkeylabel_custommacros", "_bar"], [slop, 0, slop, 0])

	Gui_Label(GUI, "ys x+0 w" 6*fWidth,, "settings_macros hotkeys|",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 4
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd gSettings_macros2 cBlack", % settings.macros.hotkey_custommacros
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.hotkey_custommacros := hwnd, Gui_AddTooltip(hwnd, "settings_macros hotkeys|")

	wEdit := Max(wHeader, 2*settings.general.fWidth + Round(settings.general.fWidth * 3.2 * 4.5)) + wHotkey - settings.general.fHeight + 4*settings.general.fWidth
	Loop 9
	{
		Gui_Label(GUI, "Section xs w" fHeight " Center gSettings_macros2", A_Index - 1, "settings_macros enable" handle, ["hwnd.settings.enable_" A_Index - 1, "_bar", "_toggle"], [slop, 0, slop, 0],, "push FFFF00", cButtons)
		If !(settings.macros["enable_" A_Index - 1] && (!Blank(settings.macros["label_" A_Index - 1]) || A_Index = 1) && !Blank(settings.macros["command_" A_Index - 1]))
			GuiControl, +Hidden, % vars.hwnd.settings["enable_" A_Index - 1 "_bar"]
		Gui_Label(GUI, "ys x+0 w" 4*fWidth,, (A_Index != 1 ? "settings_macros label" handle : ""),,,,, (A_Index != 1 ? "0x50" cButtons : 0))
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Center cBlack HWNDhwnd Limit3 gSettings_macros2" (A_Index = 1 ? " Hidden" : ""), % settings.macros["label_" A_Index - 1]
		Gui, %GUI%: Font, % "s" settings.general.fSize
		Gui_Label(GUI, "ys x+0 w" wEdit,, "settings_macros command" handle,, [0, slop, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp cBlack HWNDhwnd1 gSettings_macros2", % settings.macros["command_" A_Index - 1]
		Gui, %GUI%: Font, % "s" settings.general.fSize

		If (A_Index != 1)
			vars.hwnd.settings["label_" A_Index - 1] := hwnd, Gui_AddTooltip(hwnd, "settings_macros label" handle)
		vars.hwnd.settings["command_" A_Index - 1] := hwnd1, Gui_AddTooltip(hwnd1, "settings_macros command" handle), handle .= "|"
	}
}

Settings_macros2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "widget_")
		KeyWait, LButton

	Switch
	{
		Case InStr(check, "widget_"):
			While GetKeyState("LButton", "P")
			{
				If (control = "minus")
					settings.macros.sMenu -= (settings.macros.sMenu > 10 ? 1 : 0)
				Else If (control = "reset")
					settings.macros.sMenu := Max(settings.general.fSize, 10)
				Else settings.macros.sMenu += 1
				GuiControl, Text, % vars.hwnd.settings.widget_reset, % settings.macros.sMenu
				Sleep 150
			}
			IniWrite, % settings.macros.sMenu, % "ini" vars.poe_version "\chat macros.ini", settings, menu-widget size
			LLK_FontDimensions(settings.macros.sMenu, height, width), settings.macros.wMenu := width
			For key, hbm in vars.pics.radial.macros
				DeleteObject(hbm)
			vars.pics.radial.macros := {}

		Case InStr(check, "fasttravel_"):
			control := (RegExMatch(control, "2$") ? SubStr(control, 1, -1) : control)
			IniWrite, % (settings.macros[control] := !settings.macros[control]), % "ini" vars.poe_version "\chat macros.ini", settings, % "enable " control
			GuiControl, % (settings.macros[control] ? "-" : "+") "Hidden", % vars.hwnd.settings["fasttravel_" control "2"]
			GuiControl, % (settings.macros[control] ? "+" : "-") "Hidden", % vars.hwnd.settings["fasttravel_" control]

		Case InStr(check, "hotkey_"):
			input := LLK_ControlGet(cHWND)
			GuiControl, % (input != settings.macros["hotkey_" control] ? "-" : "+") "Hidden", % vars.hwnd.settings["hotkeysave_" control]
			GuiControl, % (input != settings.macros["hotkey_" control] ? "-" : "+") "Hidden", % vars.hwnd.settings["hotkeysave_" control "_bar"]
			If vars.linux
			{
				GuiControl, % (input != settings.macros["hotkey_" control] ? "+" : "-") "Hidden", % vars.hwnd.settings["hotkeylabel_" control]
				GuiControl, % (input != settings.macros["hotkey_" control] ? "+" : "-") "Hidden", % vars.hwnd.settings["hotkeylabel_" control "_bar"]
			}

		Case InStr(check, "hotkeysave_"):
			input := LLK_ControlGet(vars.hwnd.settings["hotkey_" control])
			If Blank(input) || Hotkeys_VK(input)
			{
				Hotkey, IfWinActive, ahk_group poe_ahk_window
				If !Blank(settings.macros["hotkey_" control])
					Hotkey, % Hotkeys_Convert(settings.macros["hotkey_" control]), % "Macro_" control, Off
				If !Blank(input)
					Hotkey, % Hotkeys_Convert(input), % "Macro_" control, On
				IniWrite, % """" (settings.macros["hotkey_" control] := input) """", % "ini" vars.poe_version "\chat macros.ini", settings, % control " hotkey"
				Settings_menu("macros")
			}
			Else LLK_ToolTip(Lang_Trans("m_hotkeys_error"), 1.5,,,, "Red")

		Case InStr(check, "enable_"):
			If Blank(LLK_ControlGet(vars.hwnd.settings["label_" control])) && (control != 0) || Blank(LLK_ControlGet(vars.hwnd.settings["command_" control]))
				Return
			IniWrite, % (settings.macros["enable_" control] := !settings.macros["enable_" control]), % "ini" vars.poe_version "\chat macros.ini", macros, % "enable " control
			GuiControl, % (settings.macros["enable_" control] ? "-" : "+") "Hidden", % vars.hwnd.settings["enable_" control "_bar"]

		Case InStr(check, "command_"):
			input := LLK_ControlGet(cHWND)
			GuiControl, % "+c" (input != settings.macros["command_" control] ? "Red" : "Black"), % cHWND
			GuiControl, % "movedraw", % cHWND

		Case InStr(check, "label_"):
			input := LLK_ControlGet(cHWND)
			GuiControl, % "+c" (input != settings.macros["label_" control] ? "Red" : "Black"), % cHWND
			GuiControl, % "movedraw", % cHWND

		Case (check = "custommacros_save"):
			Loop 9
			{
				label := LLK_ControlGet(vars.hwnd.settings["label_" A_Index - 1]), command := LLK_ControlGet(vars.hwnd.settings["command_" A_Index - 1])
				If !Blank(label) && Blank(command) || Blank(label) && !Blank(command) && (A_Index != 1)
				{
					WinGetPos, xControl, yControl, wControl, hControl, % "ahk_id " vars.hwnd.settings[(Blank(label) ? "label" : "command") "_" A_Index - 1]
					LLK_ToolTip(Lang_Trans("global_errorname"), 2, xControl, yControl + hControl,, "Red")
					Return
				}
				If (label != settings.macros["label_" A_Index - 1])
					IniWrite, % """" (settings.macros["label_" A_Index - 1] := label) . (Blank(label) ? "blank" : "") """", % "ini" vars.poe_version "\chat macros.ini", macros, % "label " A_Index - 1
				If (command != settings.macros["command_" A_Index - 1])
					IniWrite, % """" (settings.macros["command_" A_Index - 1] := command) . (Blank(command) ? "blank" : "") """", % "ini" vars.poe_version "\chat macros.ini", macros, % "command " A_Index - 1
			}
			Settings_menu("macros")
	}

	If InStr(check, "command_") || InStr(check, "label_")
	{
		Loop 9
			If (LLK_ControlGet(vars.hwnd.settings["label_" A_Index - 1]) != settings.macros["label_" A_Index - 1]) || (LLK_ControlGet(vars.hwnd.settings["command_" A_Index - 1]) != settings.macros["command_" A_Index - 1])
			{
				modified := 1
				Break
			}
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.custommacros_save
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.custommacros_save_bar
		GuiControl, % (modified ? "+" : "-") "Hidden", % vars.hwnd.settings.header_custom
	}
}

Settings_mapinfo()
{
	local
	global vars, settings, db
	static fSize, wDDL, wMapRolls

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, margin := vars.settings.xMargin, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight
	fWidth := settings.general.fWidth

	If (settings.general.lang_client = "unknown")
	{
		Settings_unsupported()
		Return
	}

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_mapinfo2", " " Lang_Trans("global_enable") " ", "settings_mapinfo enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.mapinfo)

	If settings.features.mapinfo && vars.help.settings["recentchanges map-info"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges map-info",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Map-info-panel"}

	If !settings.features.mapinfo
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_general_posleft"), Lang_Trans("m_general_posright"), Lang_Trans("m_general_postop"), Lang_Trans("m_general_posbottom")], fSize, wDDL, hDDL)
		LLK_PanelDimensions([Lang_Trans("m_mapinfo_maprolls")], fSize, wMapRolls, h), wMapRolls := Max(wMapRolls, 5*fWidth + 2*fHeight)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section Center y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm
	
	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_activation",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_mapinfo2", " " Lang_Trans("global_toggle") " ", "settings_mapinfo toggle", "hwnd.settings.activation_toggle",,,, cButtons, [(settings.mapinfo.activation = "toggle"), "White"])
	Gui_Label(GUI, "ys x+0 gSettings_mapinfo2", " " Lang_Trans("global_hold") " ", "settings_mapinfo hold", "hwnd.settings.activation_hold",,,, cButtons, [(settings.mapinfo.activation = "hold"), "White"])
	Gui_Label(GUI, "ys x+0 gSettings_mapinfo2", " " Lang_Trans("global_shiftclick") " ", "settings_mapinfo shift-click", "hwnd.settings.shiftclick", [0, slop, 0, slop],,, cButtons, settings.mapinfo.trigger)
	xMax := Max(x_anchor + 32*fWidth, LLK_ControlGetPos(vars.hwnd.settings.shiftclick).xMax)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_position") " ",,, [slop, 0, slop, 0])
	DDL := [Lang_Trans("m_general_postop"), Lang_Trans("m_general_posbottom"), Lang_Trans("m_general_posleft"), Lang_Trans("m_general_posright")], current := DDL[settings.mapinfo.position]
	Gui_Label(GUI, "ys x+0 w" wDDL " Center gSettings_mapinfo2 cLime", current, "settings_mapinfo position", "hwnd.settings.position", [0, slop, 0, slop],,, cButtons)
	vars.ddl.mapinfo_position := {"current": current, "cHWND": vars.hwnd.settings.position, "list": DDL.Clone(), "color": vars.settings.cButtons, "fSize": fSize}

	Gui_Label(GUI, "ys", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_mapinfo2", " " Lang_Trans("m_mapinfo_sidepanel") " ", "settings_mapinfo tab", "hwnd.settings.tabtoggle", [0, 1, 0, 1],,, cButtons, settings.mapinfo.tabtoggle)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_mapinfo2", settings.mapinfo.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_maps") " ", "settings_mapinfo mapmod colors",, [slop, 0, slop, 0]), handle := "", highlight := settings.mapinfo.roll_highlight
	Loop 4
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2 c" settings.mapinfo.color[A_Index], A_Index, "settings_mapinfo colors" handle, "hwnd.settings.color_" A_Index, (A_Index = 4 ? [0, slop, 0, slop] : 0),,, cButtons), handle .= "|"

	If !vars.poe_version
	{
		Gui_Label(GUI, "ys", " " Lang_Trans("m_mapinfo_logbooks",,, 1) " ", "settings_mapinfo mapmod colors|",, [slop, 0, slop, 0])
		Loop 4
			Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2 c" settings.mapinfo.eColor[A_Index], A_Index, "settings_mapinfo colors" handle, "hwnd.settings.colorlogbook_" A_Index, (A_Index = 4 ? [0, slop, 0, slop] : 0),,, cButtons), handle .= "|"
		xMax := Max(xMax, LLK_ControlGetPos(vars.hwnd.settings.colorlogbook_4).xMax)
	}

	count := settings.mapinfo.roll_types.Count()
	Gui_Label(GUI, "Section xs gSettings_mapinfo2" (highlight ? " w" wMapRolls " Center" : ""), " " Lang_Trans("m_mapinfo_maprolls") " ", "settings_mapinfo roll highlight", "hwnd.settings.roll_highlight", [1, !highlight,!highlight, !highlight],,, cButtons, highlight)
	If settings.mapinfo.roll_highlight
	{
		Gui_Label(GUI, "xs y+0 w" 5*fWidth " Center c" settings.mapinfo.roll_colors.1, "117" Lang_Trans("maps_stats", 2), "settings_mapinfo roll colors",, [0, 0, 1, 0],,, settings.mapinfo.roll_colors.2)
		Gui_Label(GUI, "yp x+0 w" fHeight " gSettings_mapinfo2",, "settings_mapinfo roll colors|", "hwnd.settings.rollcolor_1",,, "push 000000", settings.mapinfo.roll_colors.1)
		Gui_Label(GUI, "yp x+0 w" fHeight " gSettings_mapinfo2",, "settings_mapinfo roll colors||", "hwnd.settings.rollcolor_2",,, "push 000000", settings.mapinfo.roll_colors.2)
		handle := "", xMax := Max(xMax, LLK_ControlGetPos(vars.hwnd.settings.rollcolor_2).xMax)

		For index, val in settings.mapinfo.roll_types
		{
			label := (val ? Lang_Trans("maps_stats" . StrReplace(vars.poe_version, " "), A_Index + 1) : "")
			Gui_Label(GUI, (InStr("14", A_Index) ? "Section " (A_Index = 1 ? "ys x+0" : "xs y+0") : "ys x+0") " w" fHeight " Center", label, "settings_mapinfo requirements" handle,,,,, (val ? "" : settings.general.cButtons2))
			Gui_Label(GUI, "ys x+0 w" 3*fWidth,, "settings_mapinfo requirements|" handle,, [0, (A_Index = 3), 0, (A_Index = 6)],,, (val ? "0x50" cButtons : settings.general.cButtons2))
			Gui, %GUI%: Font, % "s" settings.general.fSize - 4
			If val
			{
				Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center cBlack Number HWNDhwnd1 Limit3 gSettings_mapinfo2", % settings.mapinfo.roll_requirements[val]
				vars.hwnd.settings["thresh_" val] := hwnd1, Gui_AddTooltip(hwnd1, "settings_mapinfo requirements|" handle)
			}
			handle .= "||"
			Gui, %GUI%: Font, % "s" settings.general.fSize
		}
	}

	Gui, %GUI%: Font, % "bold underline"
	Gui, %GUI%: Add, Text, % "xs Section x" x_anchor " y+" vars.settings.spacing " h" settings.general.fHeight " BackgroundTrans", % Lang_Trans("m_mapinfo_modsettings")
	Gui, %GUI%: Font, % "norm"
	Gui, %GUI%: Add, Pic, % "ys hp w-1 HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.global.help
	vars.hwnd.help_tooltips["settings_mapinfo mod settings"] := hwnd

	Gui_Label(GUI, "ys gSettings_mapinfo2", " " Lang_Trans("m_mapinfo_reset") " ", "settings_mapinfo reset tiers", "hwnd.settings.reset_tiers", slop,,, cButtons)
	xMax := Max(xMax, LLK_ControlGetPos(vars.hwnd.settings.reset_tiers).xMax)

	If !IsObject(db.mapinfo)
		DB_Load("mapinfo")

	For ID, val in settings.mapinfo.pinned
	{
		If (A_Index = 1)
			Gui_Label(GUI, "Section xs", " " Lang_Trans("m_mapinfo_pinned",,, 1) " ",,, slop), ini := settings.mapinfo.IDs
		If !(check := LLK_HasVal(db.mapinfo.mods, ID,,,, 1)) || !val
			Continue

		ID := Format("{:03}", ID), text := db.mapinfo.mods[check].text, text := InStr(text, ":") ? SubStr(text, 1, InStr(text, ":") - 1) : text, color := settings.mapinfo.color[!Blank(check := ini[ID].rank) ? check : 0]
		style := (xLast + wLast + StrLen(" " text " ") * settings.general.fWidth + fHeight >= xMax) ? "xs Section" : "ys", show := !Blank(check := ini[ID].show) ? check : 1
		If !show
			Gui, %GUI%: Font, strike
		Gui_Label(GUI, style " c" color, " " text " ",, "hwnd.settings.mapmod_" ID, [slop, 0, slop, 0],,, 0)
		Gui, %GUI%: Font, Norm Bold
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2 cRed", "–",, "hwnd.settings.unpin_" ID, [0, slop, 0, slop],,, cButtons)
		ControlGetPos, xLast,, wLast,,, % "ahk_id " vars.hwnd.settings["unpin_" ID]
		Gui, %GUI%: Font, Norm
	}

	Gui_Label(GUI, "Section xs", " " Lang_Trans("m_mapinfo_modsearch",,, 1) " ", tooltip,, [slop, 0, slop, 0])
	Gui, %GUI%: Add, Button, % "xp yp wp hp Hidden Default HWNDhwnd1 gSettings_mapinfo2", OK
	ControlGetPos, x1, y1, w1, h1,, % "ahk_id " hwnd1
	Gui_Label(GUI, "ys x+0 w" (settings.general.fWidth * vars.settings.min_width) - w1,, "settings_mapinfo modsearch",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "norm s" settings.general.fSize - 4
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd2 gSettings_mapinfo2", % vars.settings.mapinfo_search
	vars.hwnd.settings.modsearch := hwnd2, vars.hwnd.settings.modsearch_ok := hwnd1, Gui_AddTooltip(hwnd2, "settings_mapinfo modsearch")
	Gui, %GUI%: Font, % "s" settings.general.fSize

	If (search := vars.settings.mapinfo_search)
	{
		For outer in ["", ""]
		{
			If (outer = 2) && (added.Count() > 10)
			{
				Gui, %GUI%: Add, Text, % "xs Section cRed BackgroundTrans", % " " Lang_Trans("global_match", 2)
				Return
			}
			added := {}
			For mod, object in db.mapinfo.mods
			{
				If !InStr(mod, search) || added[object.ID] || settings.mapinfo.pinned[object.ID]
					Continue
				style := !added.Count() || (xLast + wLast + StrLen(" " text " ") * settings.general.fWidth + fHeight >= xMax) ? "xs Section" : "ys", added[object.ID] := 1
				If (outer = 1)
					Continue
				ID := Format("{:03}", object.ID), color := settings.mapinfo.color[!Blank(check := ini[ID].rank) ? check : 0]
				show := !Blank(check := ini[ID].show) ? check : 1, text := InStr(object.text, ":") ? SubStr(object.text, 1, InStr(object.text, ":") - 1) : object.text
				If !show
					Gui, %GUI%: Font, strike
				hwnd := Gui_Label(GUI, style " c" color, " " text " ",, "hwnd.settings.mapmod_" ID, [slop, 0, slop, 0],,, 0).back
				Gui, %GUI%: Font, Norm Bold
				ControlGetPos, xLast,, wLast,,, % "ahk_id " hwnd

				Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_mapinfo2 cLime", "+",, "hwnd.settings.pin_" ID, [0, slop, 0, slop],,, cButtons)
				Gui, %GUI%: Font, Norm
			}
		}
	}
}

Settings_mapinfo2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegExMatch(check, "i)font_|reset_tiers")
		KeyWait, LButton

	Switch check
	{
		Case "enable":
			IniWrite, % (settings.features.mapinfo := !settings.features.mapinfo), % "ini" vars.poe_version "\config.ini", features, enable map-info panel
			Settings_menu("map-info")
			LLK_Overlay(vars.hwnd.mapinfo.main, "destroy")
		Case "activation_toggle":
			IniWrite, % (settings.mapinfo.activation := "toggle"), % "ini" vars.poe_version "\map info.ini", settings, activation
			GuiControl, % "+cLime", % cHWND
			GuiControl, % "movedraw", % cHWND
			GuiControl, % "+cWhite", % vars.hwnd.settings.activation_hold
			GuiControl, % "movedraw", % vars.hwnd.settings.activation_hold
		Case "activation_hold":
			IniWrite, % (settings.mapinfo.activation := "hold"), % "ini" vars.poe_version "\map info.ini", settings, activation
			GuiControl, % "+cLime", % cHWND
			GuiControl, % "movedraw", % cHWND
			GuiControl, % "+cWhite", % vars.hwnd.settings.activation_toggle
			GuiControl, % "movedraw", % vars.hwnd.settings.activation_toggle
		Case "shiftclick":
			settings.mapinfo.trigger := !settings.mapinfo.trigger, Settings_ScreenChecksValid()
			IniWrite, % settings.mapinfo.trigger, % "ini" vars.poe_version "\map info.ini", settings, enable shift-clicking
			GuiControl, % "+c" (settings.mapinfo.trigger ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "position":
			input := Gui_DropDownList(vars.ddl.mapinfo_position, LLK_WinGetPos(cHWND, "array"), "Center", 1)
			If Blank(input) || IsObject(input) && Blank(input.1 . input.2)
				Return
			IniWrite, % (settings.mapinfo.position := input.2), % "ini" vars.poe_version "\map info.ini", settings, position
			vars.ddl.mapinfo_position.current := input.1
		Case "tabtoggle":
			IniWrite, % (settings.mapinfo.tabtoggle := !settings.mapinfo.tabtoggle), % "ini" vars.poe_version "\map info.ini", settings, show panel while holding tab
			GuiControl, % "+c" (settings.mapinfo.tabtoggle ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "modsearch":
			GuiControl, +cBlack, % cHWND
		Case "modsearch_ok":
			vars.settings.mapinfo_search := LLK_ControlGet(cHWND := vars.hwnd.settings.modsearch), Settings_menu("map-info",, 0)
			Return
		Case "reset_tiers":
			If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.reset_tiers_bar, "LButton",,, 500, "Red", vars.settings.cButtons)
			{
				For key, val in IniBatchRead("ini" vars.poe_version "\map info.ini")
					If !IsNumber(key)
						Continue
					Else
					{
						key := (key < 100 ? "0" : "") . (key < 10 ? "0" : "") . key
						IniDelete, % "ini" vars.poe_version "\map info.ini", % key
					}
				Init_mapinfo(), Settings_menu("map-info")
			}
			Else Return
		Default:
			If InStr(check, "font_")
			{
				While GetKeyState("LButton", "P")
				{
					If (control = "reset")
						settings.mapinfo.fSize := settings.general.fSize
					Else settings.mapinfo.fSize += (control = "minus") ? -1 : 1, settings.mapinfo.fSize := (settings.mapinfo.fSize < 6) ? 6 : settings.mapinfo.fSize
					GuiControl, text, % vars.hwnd.settings.font_reset, % settings.mapinfo.fSize
					Sleep 150
				}
				IniWrite, % settings.mapinfo.fSize, % "ini" vars.poe_version "\map info.ini", settings, font-size
				LLK_FontDimensions(settings.mapinfo.fSize, height, width), settings.mapinfo.fWidth := width, settings.mapinfo.fHeight := height
			}
			Else If (check = "roll_highlight")
			{
				IniWrite, % (settings.mapinfo.roll_highlight := !settings.mapinfo.roll_highlight), % "ini" vars.poe_version "\map info.ini", settings, highlight map rolls
				Settings_menu("map-info")
			}
			Else If InStr(check, "thresh_")
			{
				IniWrite, % (settings.mapinfo.roll_requirements[control] := LLK_ControlGet(cHWND)), % "ini" vars.poe_version "\map info.ini", UI, % control " requirement"
				Return
			}
			Else If InStr(check, "rollcolor")
			{
				KeyWait, LButton
				KeyWait, RButton
				color := (vars.system.click = 1) ? RGB_Picker(settings.mapinfo.roll_colors[control]) : (control = 1 ? "000000" : "FFFF00")
				If Blank(color)
					Return
				IniWrite, % """" (settings.mapinfo.roll_colors[control] := color) """", % "ini"vars.poe_version "\map info.ini", UI, % "map rolls " (control = 1 ? "text" : "back") " color"
				Settings_menu("map-info")
			}
			Else If InStr(check, "color")
			{
				key := InStr(check, "color_") ? "color" : "eColor"
				If (vars.system.click = 1)
					picked_rgb := RGB_Picker(settings.mapinfo[key][control])
				If (vars.system.click = 1) && Blank(picked_rgb)
					Return
				Else settings.mapinfo[key][control] := (vars.system.click = 1) ? picked_rgb : settings.mapinfo[InStr(check, "color_") ? "dColor" : "eColor_default"][control]

				IniWrite, % settings.mapinfo[key][control], % "ini" vars.poe_version "\map info.ini", UI, % InStr(check, "color_") ? (control = 5 ? "header" : "difficulty " control) " color" : "logbook " control " color"
				Settings_menu()
			}
			Else If InStr(check, "pin_")
			{
				KeyWait, LButton
				If InStr(check, "unpin_")
				{
					settings.mapinfo.pinned.Delete(control)
					IniDelete, % "ini" vars.poe_version "\map info.ini", pinned, % control
				}
				Else IniWrite, % (settings.mapinfo.pinned[control] := 1), % "ini" vars.poe_version "\map info.ini", pinned, % control
				Settings_menu("map-info",, 0)
				Return
			}
			Else LLK_ToolTip("no action")

			If WinExist("ahk_id "vars.hwnd.mapinfo.main)
				Mapinfo_Parse(0, vars.poe_version), Mapinfo_GUI(GetKeyState(vars.hotkeys.tab, "P") ? 2 : 0)
	}
}

Settings_maptracker()
{
	local
	global vars, settings
	static fSize, wMaps, wOn, wKills, wContent, wMapinfo, wSideArea, wLoot, wColumns, wContentHeader

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight, fWidth := settings.general.fWidth
	radius := settings.general.radius, kills := settings.maptracker.kills, mechanics := settings.maptracker.mechanics, cButtons2 := settings.general.cButtons2, enabled := settings.features.maptracker
	If (settings.general.lang_client = "unknown")
	{
		Settings_unsupported()
		Return
	}

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_maptracker2", " " Lang_Trans("global_enable") " ", "settings_maptracker enable", "hwnd.settings.enable", slop,,, cButtons, enabled)

	If settings.features.maptracker && vars.help.settings["recentchanges map-tracker"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges map-tracker",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, !enabled, 0, !enabled],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Map‐Tracker"}

	If !settings.features.maptracker
		Return

	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"
	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize, columns := [[], [], [], []], column := 1, wColumns := [], column2 := 1
		LLK_PanelDimensions([Lang_Trans("global_maps"), Lang_Trans("global_meta",,, 1)], fSize, wMaps, hMaps)
		LLK_PanelDimensions([Lang_Trans("global_on"), Lang_Trans("global_off")], fSize, wOn, hOn)
		LLK_PanelDimensions([Lang_Trans("m_maptracker_kills"), Lang_Trans("global_omnikey", 2)], fSize, wKills, hKills)
		LLK_PanelDimensions([Lang_Trans("maptracker_content")], fSize, wContent, hContent)
		LLK_PanelDimensions([Lang_Trans("ms_map-info")], fSize, wMapinfo, hMapinfo)
		LLK_PanelDimensions([Lang_Trans("m_maptracker_sidearea"), (vars.poe_version ? "" : Lang_Trans("m_maptracker_loot"))], fSize, wSideArea, hSideArea)
		If !vars.poe_version
			LLK_PanelDimensions([Lang_Trans("m_maptracker_loot")], fSize, wLoot, hLoot)
		Else wLoot := 0

		LLK_PanelDimensions([Lang_Trans("maptracker_content") . Lang_Trans("global_colon") " " Lang_Trans("m_maptracker_dialogue",,, 1)], fSize, wContentHeader, h)
		LLK_PanelDimensions([Lang_Trans("maptracker_content") . Lang_Trans("global_colon") " " Lang_Trans("m_maptracker_screen",,, 1)], fSize, wContentHeader2, h)
		For mechanic, type in vars.maptracker.mechanics
			If (type != 1)
				Continue
			Else columns[column].Push(Lang_Trans("mechanic_" mechanic)), column := (column != 4 ? column + 1 : 1)

		For mechanic, type in vars.maptracker.mechanics
			If (type != 2)
				Continue
			Else columns[column2].Push(Lang_Trans("mechanic_" mechanic)), column2 := (column2 != 4 ? column2 + 1 : 1)

		For index, val in columns
			LLK_PanelDimensions(val, fSize, w, h), wColumns[index] := w

		wContentHeader := Max(wContentHeader, wContentHeader2)
		If (wContentHeader < wColumns.1 + wColumns.2 + wColumns.3 + wColumns.4)
			wContentHeader := wColumns.1 + wColumns.2 + wColumns.3 + wColumns.4
		Else wColumns.4 := wContentHeader - (wColumns.1 + wColumns.2 + wColumns.3)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_panelsize") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_maptracker2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_maptracker2", settings.maptracker.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_maptracker2", "+", "setings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_maptracker2", " " Lang_Trans("m_maptracker_bosstags") " ", "settings_maptracker rename", "hwnd.settings.rename",,,, cButtons, settings.maptracker.rename)
	Gui_Label(GUI, "ys x+0 gSettings_maptracker2", " " Lang_Trans("m_maptracker_pausehide") " ", "settings_maptracker hide", "hwnd.settings.hide", [0, 1, 0, 1],,, cButtons, settings.maptracker.hide)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_maptracker_tracking")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs w" wMaps " Center", Lang_Trans("global_meta",,, 1),,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_maptracker2", " " Lang_Trans("m_maptracker_notes") " ", "settings_maptracker notes", "hwnd.settings.notes",,,, cButtons, settings.maptracker.notes)

	Gui_Label(GUI, "ys x+0 gSettings_maptracker2", " " Lang_Trans("m_maptracker_character") " ", "settings_maptracker character", "hwnd.settings.character",,,, cButtons, settings.maptracker.character)

	Gui_Label(GUI, "ys x+0 gSettings_maptracker2", " " Lang_Trans("m_maptracker_league") " ", "settings_maptracker league", "hwnd.settings.league", [0, slop, 0, slop],,, cButtons, settings.maptracker.league)

	Gui_Label(GUI, "Section xs w" wMaps " h" 2*fHeight - 2 " Center 0x200", Lang_Trans("global_maps"),,, [slop, 0, slop, 0], radius)
	
	Gui_Label(GUI, "Section ys x+0 w" (kills ? wKills : wContent) " Center gSettings_maptracker2", Lang_Trans("m_maptracker_kills"), "settings_maptracker kill-tracker", "hwnd.settings.kills",,, (kills ? "push FFFF00" : ""), cButtons, kills)

	Gui_Label(GUI, "ys x+0 w" Max(wMapinfo, (kills ? wContent : wLoot)) " Center gSettings_maptracker2", Lang_Trans("ms_map-info"), "settings_maptracker mapinfo", "hwnd.settings.mapinfo",,,, cButtons, [(settings.maptracker.mapinfo && settings.features.mapinfo), (!settings.features.mapinfo ? "FF8000" : settings.general.cDisabled)])

	Gui_Label(GUI, "ys x+0 w" Max(wSideArea, (kills ? wLoot : 0)) " Center gSettings_maptracker2", Lang_Trans("m_maptracker_sidearea"), "settings_maptracker side-content", "hwnd.settings.sidecontent", [0, slop, 0, 0],,, cButtons, settings.maptracker.sidecontent)

	If kills
		Gui_Label(GUI, "Section xs y+0 w" wKills " Center gSettings_maptracker2", Lang_Trans("global_omnikey", 2), "settings_maptracker kill-tracker omni-key", "hwnd.settings.kills_omnikey",,, "push FFFF00", cButtons, settings.maptracker.kills_omnikey), style := "ys x+0 w" Max(wContent, wMapinfo)
	Else style := "Section xs y+0 w" Max(wKills, wContent)

	Gui_Label(GUI, style " Center gSettings_maptracker2", Lang_Trans("maptracker_content"), "settings_maptracker mechanics", "hwnd.settings.mechanics",,,, cButtons, mechanics)
	If !vars.poe_version
		Gui_Label(GUI, "ys x+0 w" Max(wLoot, (kills ? wSideArea : wMapinfo)) " Center gSettings_maptracker2", Lang_Trans("m_maptracker_loot"), "settings_maptracker loot-tracker", "hwnd.settings.loot", [0, 0, 0, (kills && slop)],,, cButtons, settings.maptracker.loot)
	Else Gui_Label(GUI, "ys x+0 w" (kills ? wSideArea : wMapinfo),,,, [0, 0, 0, (kills && slop)],,, cButtons2)

	If !kills
		Gui_Label(GUI, "ys x+0 w" wSideArea,,,, [0, 0, 0, slop],,, cButtons2)

	If settings.maptracker.mechanics
	{
		added := 0
		If (general_mechanics := LLK_HasVal(vars.maptracker.mechanics, 0)) ; note: section currently empty -- keep it in case content such as nameless seer and reflecting mist returns
			For mechanic, type in vars.maptracker.mechanics
			{
				If type
					Continue
				added += 1, color := (settings.maptracker[mechanic] ? " cLime" : settings.general.cDisabled)
				Gui, %GUI%: Add, Text, % (added = 1 ? "Section xs x+" vars.settings.xMargin " y+-1" : "ys") " Border BackgroundTrans gSettings_maptracker2 HWNDhwnd" color, % " " Lang_Trans("mechanic_" mechanic) " "
				Gui, %GUI%: Add, Progress, % "Disabled xp yp wp hp Border HWNDhwnd1 Background" vars.settings.cButtons2 " c" vars.settings.cButtons, 100
				vars.hwnd.settings["mechanic_"mechanic] := hwnd, vars.hwnd.help_tooltips["settings_maptracker dialoguemechanic"handle] := hwnd1, handle .= "|"
			}

		Gui_Label(GUI, "Section xs" (!added ? " x" x_anchor : "") " w" wContentHeader, " " Lang_Trans("maptracker_content") . Lang_Trans("global_colon") " " Lang_Trans("m_maptracker_dialogue",,, 1), "settings_maptracker dialogue tracking",, [slop, slop, 0, 0])

		added := 0, ingame_dialogs := vars.maptracker.dialog := InStr(LLK_FileRead(vars.system.config), "output_all_dialogue_to_chat=true") ? 1 : 0, dialogs := LLK_HasVal(vars.maptracker.mechanics, 1,,, 1), column := 1
		For mechanic, type in vars.maptracker.mechanics
		{
			If (type != 1)
				Continue
			added += 1, color := (!ingame_dialogs ? " cRed" : settings.maptracker[mechanic] ? " cLime" : " c" settings.general.cDisabled)
			hwnd := Gui_Label(GUI, (RegexMatch(added, "^(1|5|9)$") ? "Section xs y+0" : "ys x+0") " w" wColumns[column] " Center gSettings_maptracker2" color, Lang_Trans("mechanic_" mechanic), "settings_maptracker dialoguemechanic" handle, "hwnd.settings.mechanic_" mechanic, [0, 0, (slop && !dialogs[added + 4] && RegexMatch(added, "^(1|5|9)$")), (slop && !Mod(added, 4) && added = dialogs[dialogs.MaxIndex()])],,, cButtons)
			handle .= "|", column := (column != 4 ? column + 1 : 1)
		}

		If Mod(added, 4)
			width := wContentHeader - (LLK_ControlGetPos(hwnd.back).xMax - x_anchor) + (vars.linux ? 1 : 0), Gui_Label(GUI, "ys x+0 w" width,,,, [0, 0, 0, slop],,, cButtons2)

		Gui_Label(GUI, "Section xs w" wContentHeader, " " Lang_Trans("maptracker_content") . Lang_Trans("global_colon") " " Lang_Trans("m_maptracker_screen",,, 1), "settings_maptracker screen tracking",, [slop, slop, 0, 0])
		handle := "", added := 0, screens := LLK_HasVal(vars.maptracker.mechanics, 2,,, 1), column := 1
		For mechanic, type in vars.maptracker.mechanics
		{
			If (type != 2)
				Continue
			added += 1, color := !FileExist("img\Recognition ("vars.client.h "p)\Mapping Tracker\"mechanic . vars.poe_version ".bmp") ? " cRed" : settings.maptracker[mechanic] ? " cLime" : " c" settings.general.cDisabled
			hwnd := Gui_Label(GUI, (RegexMatch(added, "^(1|5|9)$") ? "Section xs y+0" : "ys x+0") " w" wColumns[column] " Center gSettings_maptracker2" color, Lang_Trans("mechanic_" mechanic), "settings_maptracker screenmechanic" handle, "hwnd.settings.screenmechanic_" mechanic, [0, 0, (slop && !screens[added + 4] && RegexMatch(added, "^(1|5|9)$")), (slop && !Mod(added, 4) && added = screens[screens.MaxIndex()])],,, cButtons)
			handle .= "|", column := (column != 4 ? column + 1 : 1)
		}

		If Mod(added, 4)
			width := wContentHeader - (LLK_ControlGetPos(hwnd.back).xMax - x_anchor) + (vars.linux ? 1 : 0), Gui_Label(GUI, "ys x+0 w" width,,,, [0, 0, 0, slop],,, cButtons2)

		Gui_Label(GUI, "Section xs", " " Lang_Trans("m_maptracker_portalreminder",,, 1) " ",,, [slop, 0, (slop && !settings.maptracker.portal_reminder), 0])
		hwnd := Gui_Label(GUI, "ys x+0 w" wOn " Center gSettings_maptracker2", Lang_Trans("global_" (settings.maptracker.portal_reminder ? "on" : "off")), "settings_maptracker portal reminder", "hwnd.settings.portal_reminder", [0, slop, 0, (slop && !settings.maptracker.portal_reminder)],,, cButtons, settings.maptracker.portal_reminder)

		If settings.maptracker.portal_reminder
		{
			hwnd2 := Gui_Label(GUI, "Section xs y+0" (Blank(settings.maptracker.portal_hotkey) ? " cRed" : ""), " " Lang_Trans("global_hotkey") " ",, "hwnd.settings.portal_hotkey_label", [0, 0, slop, 0])
			Gui_Label(GUI, "ys x+0 w" LLK_ControlGetPos(hwnd.back).xMax - LLK_ControlGetPos(hwnd2.back).xMax,, "settings_maptracker portal hotkey",, [0, 0, 0, slop],,, "0x50" cButtons)
			Gui, %GUI%: Font, % "s" settings.general.fSize - 2
			Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center cBlack gSettings_maptracker2 HWNDhwnd", % settings.maptracker.portal_hotkey
			Gui, %GUI%: Font, % "s" settings.general.fSize
			vars.hwnd.settings.portal_hotkey := hwnd, Gui_AddTooltip(hwnd, "settings_maptracker portal hotkey")
		}
	}
}

Settings_maptracker2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
		KeyWait, LButton

	Switch check
	{
		Case "enable":
			IniWrite, % (settings.features.maptracker := !settings.features.maptracker), % "ini" vars.poe_version "\config.ini", features, enable map tracker
			If !settings.features.maptracker
				vars.maptracker.Delete("map"), LLK_Overlay(vars.hwnd.maptracker.main, "destroy")
			Settings_menu("mapping tracker")

			If WinExist("ahk_id " vars.hwnd.radial.main)
				LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
		Case "hide":
			IniWrite, % (settings.maptracker.hide := ! settings.maptracker.hide), % "ini" vars.poe_version "\map tracker.ini", settings, hide panel when paused
			If LLK_Overlay(vars.hwnd.maptracker.main, "check")
				Maptracker_GUI()
			GuiControl, % "+c" (settings.maptracker.hide ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "loot":
			settings.maptracker.loot := !settings.maptracker.loot, Settings_ScreenChecksValid()
			IniWrite, % settings.maptracker.loot, % "ini" vars.poe_version "\map tracker.ini", settings, enable loot tracker
			GuiControl, % "+c" (settings.maptracker.loot ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "kills":
			vars.maptracker.refresh_kills := ""
			IniWrite, % (settings.maptracker.kills := !settings.maptracker.kills), % "ini" vars.poe_version "\map tracker.ini", settings, enable kill tracker
			GuiControl, % "+c" (settings.maptracker.kills ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			Settings_menu()
		Case "kills_omnikey":
			IniWrite, % (settings.maptracker.kills_omnikey := !settings.maptracker.kills_omnikey), % "ini" vars.poe_version "\map tracker.ini", settings, omni-key refreshes kills
			GuiControl, % "+c" (settings.maptracker.kills_omnikey ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "mapinfo":
			If !settings.features.mapinfo
				Return
			IniWrite, % (settings.maptracker.mapinfo := !settings.maptracker.mapinfo), % "ini" vars.poe_version "\map tracker.ini", settings, log mods from map-info panel
			GuiControl, % "+c" (settings.maptracker.mapinfo ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "notes":
			IniWrite, % (settings.maptracker.notes := !settings.maptracker.notes), % "ini" vars.poe_version "\map tracker.ini", settings, enable notes
			GuiControl, % "+c" (settings.maptracker.notes ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			Maptracker_GUI()
		Case "sidecontent":
			IniWrite, % (settings.maptracker.sidecontent := !settings.maptracker.sidecontent), % "ini" vars.poe_version "\map tracker.ini", settings, track side-areas
			GuiControl, % "+c" (settings.maptracker.sidecontent ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "rename":
			IniWrite, % (settings.maptracker.rename := !settings.maptracker.rename), % "ini" vars.poe_version "\map tracker.ini", settings, rename boss maps
			GuiControl, % "+c" (settings.maptracker.rename ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		Case "character":
			IniWrite, % (settings.maptracker.character := !settings.maptracker.character), % "ini" vars.poe_version "\map tracker.ini", settings, log character info
			GuiControl, % "+c" (settings.maptracker.character ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			Maptracker_GUI()
		Case "league":
			IniWrite, % (settings.maptracker.league := !settings.maptracker.league), % "ini" vars.poe_version "\map tracker.ini", settings, log league info
			GuiControl, % "+c" (settings.maptracker.league ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			Maptracker_GUI()
		Case "mechanics":
			IniWrite, % (settings.maptracker.mechanics := !settings.maptracker.mechanics), % "ini" vars.poe_version "\map tracker.ini", settings, track league mechanics
			Settings_menu("mapping tracker")
		Case "portal_reminder":
			IniWrite, % (settings.maptracker.portal_reminder := !settings.maptracker.portal_reminder), % "ini" vars.poe_version "\map tracker.ini", settings, portal-scroll reminder
			Settings_menu("mapping tracker")
		Case "portal_hotkey":
			input := LLK_ControlGet(cHWND)
			If (StrLen(input) != 1)
				Loop, Parse, % "#!^+"
					input := StrReplace(input, A_LoopField)
			If !Blank(input) && Hotkeys_VK(input)
			{
				settings.maptracker.portal_hotkey := LLK_ControlGet(cHWND)
				IniWrite, % settings.maptracker.portal_hotkey, % "ini" vars.poe_version "\map tracker.ini", settings, portal-scroll hotkey
				GuiControl, +cBlack, % cHWND
				GuiControl, movedraw, % cHWND
				GuiControl, +cWhite, % vars.hwnd.settings.portal_hotkey_label
				GuiControl, movedraw, % vars.hwnd.settings.portal_hotkey_label
				Init_maptracker()
			}
			Else
			{
				GuiControl, +cRed, % cHWND
				GuiControl, movedraw, % cHWND
				GuiControl, +cRed, % vars.hwnd.settings.portal_hotkey_label
				GuiControl, movedraw, % vars.hwnd.settings.portal_hotkey_label
			}
		Default:
			If InStr(check, "font_")
			{
				While GetKeyState("LButton", "P")
				{
					If (control = "minus")
						settings.maptracker.fSize -= (settings.maptracker.fSize > 6) ? 1 : 0
					Else If (control = "reset")
						settings.maptracker.fSize := settings.general.fSize
					Else If (control = "plus")
						settings.maptracker.fSize += 1
					GuiControl, text, % vars.hwnd.settings.font_reset, % settings.maptracker.fSize
					Sleep 150
				}
				LLK_FontDimensions(settings.maptracker.fSize, height, width), settings.maptracker.fWidth := width, settings.maptracker.fHeight := height
				IniWrite, % settings.maptracker.fSize, % "ini" vars.poe_version "\map tracker.ini", settings, font-size
				If WinExist("ahk_id "vars.hwnd.maptracker.main)
					Maptracker_GUI()
				If WinExist("ahk_id "vars.hwnd.maptracker_logs.main)
					Maptracker_Logs()
			}
			Else If InStr(check, "mechanic_")
			{
				If InStr(check, "screen") && (vars.system.click = 2)
				{
					pClipboard := Screenchecks_ImageRecalibrate()
					If (pClipboard <= 0)
						Return

					If vars.pics.maptracker_checks[control]
						DeleteObject(vars.pics.maptracker_checks[control])
					vars.pics.maptracker_checks[control] := Gdip_CreateHBITMAPFromBitmap(pClipboard, 0)
					Gdip_SaveBitmapToFile(pClipboard, "img\Recognition ("vars.client.h "p)\Mapping Tracker\"control . vars.poe_version ".bmp", 100), Gdip_DisposeImage(pClipboard)
					GuiControl, % "+c"(settings.maptracker[control] ? "Lime" : settings.general.cDisabled), % vars.hwnd.settings["screenmechanic_"control]
					GuiControl, movedraw, % vars.hwnd.settings["screenmechanic_"control]
					Return
				}
				If InStr(check, "screen") && !FileExist("img\Recognition ("vars.client.h "p)\Mapping Tracker\"control . vars.poe_version ".bmp")
					Return
				If !RegexMatch(check, "i)screen|seer|mist") && !vars.maptracker.dialog
				{
					LLK_ToolTip(Lang_Trans("maptracker_dialogue"), 3,,,, "red")
					Return
				}
				settings.maptracker[control] := !settings.maptracker[control]
				IniWrite, % settings.maptracker[control], % "ini" vars.poe_version "\map tracker.ini", mechanics, % control
				GuiControl, % "+c"(settings.maptracker[control] ? "Lime" : settings.general.cDisabled), % cHWND
				GuiControl, movedraw, % cHWND
			}
			Else If InStr(check, "color_")
			{
				If (vars.system.click = 1)
				{
					picked_rgb := RGB_Picker(settings.maptracker.colors[control])
					If Blank(picked_rgb)
						Return
				}
				settings.maptracker.colors[control] := (vars.system.click = 1) ? picked_rgb : settings.maptracker.dColors[control]
				IniWrite, % """" settings.maptracker.colors[control] """", % "ini" vars.poe_version "\map tracker.ini", UI, % control " color"
				GuiControl, % "+c" settings.maptracker.colors[control], % vars.hwnd.settings[check "_bar"]
				If InStr(check, "selected")
					If WinExist("ahk_id " vars.hwnd.maptracker_logs.main)
						Maptracker_Logs()
					Else LLK_Overlay(vars.hwnd.maptracker_logs.main, "destroy")
			}
			Else LLK_ToolTip("no action")

			If WinExist("ahk_id " vars.hwnd.maptracker_logs.main)
				LLK_Overlay(vars.hwnd.settings.main, "show", 0)
	}
}

Settings_menu(section := "", mode := 0, NA := 1) ;mode parameter is used when manually calling this function to refresh the window
{
	local
	global vars, settings, json
	static toggle := 0, fSize, section_width, dIcon, fHeight, wHeader, cBorder, cBorder_check

	If !IsObject(vars.updater.changelog)
		vars.updater.changelog := json.Load(LLK_FileRead("data\changelog.json"))
		, UpdateSort()

	If !IsObject(vars.hwnd.settings)
		animate := 1

	If vars.settings.wait
		Return
	Else If !settings.general.dev && (WinExist("ahk_id " vars.hwnd.cheatsheet_menu.main) || WinExist("ahk_id " vars.hwnd.searchstrings_menu.main) || WinExist("ahk_id "vars.hwnd.leveltracker_screencap.main)
	|| WinExist("ahk_id " vars.hwnd.leveltracker_editor.main) || WinExist("ahk_id " vars.hwnd.leveltracker_gempickups.main))
	{
		LLK_ToolTip(Lang_Trans("global_configwindow"), 2,,,, "yellow")
		Return
	}

	If !section || (NA = "tray")
		section := (vars.settings.active_last ? vars.settings.active_last : "general")

	If (NA = "tray")
		If !WinExist("ahk_group poe_window")
			Return
		Else
		{
			WinActivate, % "ahk_group poe_window"
			WinWaitActive, % "ahk_group poe_window",, 3
			If ErrorLevel
				Return
		}

	If !IsObject(vars.settings)
	{
		If !vars.poe_version
			vars.settings := {"sections": ["general", "client", "hotkeys", "screen-checks", "notifications", "updater", "addons", "donations", "actdecoder", "leveling tracker", "betrayal-info", "macros", "cheat-sheets", "clone-frames", "anoints", "filterspoon", "item-info", "map-info", "mapping tracker", "minor qol tools", "sanctum", "search-strings", "stash-ninja", "tldr-tooltips", "exchange"], "sections2": []}
		Else vars.settings := {"sections": ["general", "client", "hotkeys", "screen-checks", "notifications", "updater", "addons", "donations", "actdecoder", "leveling tracker", "macros", "cheat-sheets", "clone-frames", "anoints", "filterspoon", "item-info", "map-info", "mapping tracker", "minor qol tools", "runeshaping", "search-strings", "sanctum", "stash-ninja", "statlas", "exchange"], "sections2": []}
		For index, val in vars.settings.sections
			vars.settings.sections2.Push(Lang_Trans("ms_" val, (vars.poe_version && val = "sanctum") ? 2 : 1))
		If Blank(settings.general.theme) ;Gui_MsgBox during startup may be called before general/global settings have been loaded, so use placeholder defaults for now
		{
			If !IsObject(settings)
				settings := {"general": {}}
			Else If !IsObject(settings.general)
				settings.general := {}
			settings.general.cButtons := "404040", settings.general.cButtons2 := "646464", settings.general.fSize := 16, settings.general.fWidth := 11, settings.general.fHeight := 26
		}
		vars.settings.cButtons := "171750", vars.settings.cButtons2 := "252580", vars.settings.cButtons3 := "3030CC", vars.settings.min_width := 30, vars.settings.cEnabled := "Lime", vars.settings.cDisabled := "Gray"
	}

	If (section = "init")
		Return

	If InStr(section, "addons_")
		sub_section := SubStr(section, InStr(section, "_") + 1), section := "addons"

	If !Blank(LLK_HasVal(vars.hwnd.settings, section))
	{
		section := LLK_HasVal(vars.hwnd.settings, section)
		KeyWait, LButton
	}

	If (mode != 1) && (vars.settings.active = "hotkeys") && (section != "hotkeys")
		Init_hotkeys()

	xMargin := vars.settings.xMargin := Round(settings.general.fWidth*0.75), vars.settings.line1 := Ceil(settings.general.fHeight/8)
	vars.settings.spacing := Ceil(settings.general.fHeight/3), vars.settings.wait := 1, vars.settings.last_refresh := A_TickCount, slop := settings.general.slop, radius := settings.general.radius

	If !IsNumber(mode)
		mode := 0
	vars.settings.active := vars.settings.active_last := section ;which section of the settings menu is currently active (for purposes of reloading the correct section after restarting)

	If WinExist("ahk_id "vars.hwnd.settings.main)
	{
		WinGetPos, xPos, yPos,,, % "ahk_id " vars.hwnd.settings.main
		vars.settings.x := xPos, vars.settings.y := yPos
	}

	vars.settings.GUI_toggle := toggle := !toggle, GUI_name := "settings_menu" toggle, animations := settings.general.animations
	Gui, %GUI_name%: New, % "-DPIScale -Caption +LastFound +AlwaysOnTop +ToolWindow HWNDsettings_menu" (vars.linux ? " +Border" : " +E0x02000000 +E0x00080000"), LLK-UI: Settings Menu (%section%)
	Gui, %GUI_name%: Color, Black
	WinSet, TransColor, % "Purple" (animate && animations.enable ? " " animations.trans : "")
	Gui, %GUI_name%: Margin, % vars.settings.xMargin, % vars.settings.line1
	Gui, %GUI_name%: Font, % "s" settings.general.fSize - 2 " cWhite", % vars.system.font
	hwnd_old := vars.hwnd.settings.main, vars.hwnd.settings := {"main": settings_menu, "GUI_name": GUI_name}

	Gui, %GUI_name%: Add, Text, % "Section x0 y0 w" settings.general.fWidth*2 " h" settings.general.fHeight " 0x200 Center BackgroundTrans gSettings_menuClose HWNDhwnd", % "x"
	Gui, %GUI_name%: Add, Text, % "Section x0 y0 hp Center BackgroundTrans 0x200 gSettings_general2 HWNDhwnd1", % "exile ui: " Lang_Trans("global_window")
	vars.hwnd.settings.winx := hwnd, vars.hwnd.settings.winbar := hwnd1, active := (vars.settings.active = "general"), cButtons := settings.general.cButtons, cButtons2 := settings.general.cButtons2
	ControlGetPos,,,, hWinbar,, ahk_id %hwnd1%

	If (fSize != settings.general.fSize)
	{
		fHeight := settings.general.fHeight - 2, LLK_PanelDimensions(vars.settings.sections2, settings.general.fSize, section_width, height)
		For key, hbm in vars.pics.settings
			DeleteObject(hbm)
		dIcon := Round((fHeight + 2) * 2), wHeader := dIcon * (FileExist("add-ons") ? 8 : 7)
		vars.pics.settings := {}, fSize := settings.general.fSize, vars.pics.settings.selection_general := LLK_ImageCache("img\GUI\settings\general.png", dIcon)
	}

	Gui, %GUI_name%: Font, % "s" settings.general.fSize - 2
	Gui_Label(GUI_name, (vars.general.safe_mode ? "Hidden " : "") "Section xs x" xMargin " y+" vars.settings.line1 " w" section_width " Center", Lang_Trans("ms_header"),,, [slop, 0, 0, 0], radius, -2)
	Gui_Label(GUI_name, (vars.general.safe_mode ? "Hidden " : "") "Section ys x+0 w" wHeader " Center", Lang_Trans("ms_header2"),,, [0, slop, 0, 0], radius, - 2)
	Gui, %GUI_name%: Font, % "s" settings.general.fSize
	Loop, % (vars.linux ? 2 : 1)
	{
		Gui, %GUI_name%: Add, Pic, % (vars.general.safe_mode || vars.linux && A_Index = 1 ? "Hidden " : "") . (A_Index = 2 ? "xp yp" : "Section xs y+0") " BackgroundTrans HWNDhwnd gSettings_menu", % "HBitmap:*" vars.pics.settings.selection_general
		If (A_Index = 2)
			Break
		Gui, %GUI_name%: Add, Pic, % (vars.general.safe_mode ? "Hidden " : "") "xp yp BackgroundTrans HWNDhwnd1", % "HBitmap:" Gui_BackgroundPanel([hwnd],, radius, (active ? "push FFFF00" : ""), cButtons)
	}
	ControlGetPos, x, y,, h,, ahk_id %hwnd%
	vars.hwnd.settings.general := hwnd, vars.settings.xSelection := x, vars.settings.ySelection := y + h + vars.settings.xMargin, vars.settings.wSelection := section_width
	vars.hwnd.settings["background_general"] := hwnd1, vars.hwnd.help_tooltips["settings_selection general"] := (vars.linux ? hwnd : hwnd1), vars.settings.x_anchor := vars.settings.wSelection + 2*vars.settings.xMargin
	feature_check := {"actdecoder": "actdecoder", "betrayal-info": "betrayal", "cheat-sheets": "cheatsheets", "leveling tracker": "leveltracker", "mapping tracker": "maptracker", "map-info": "mapinfo", "tldr-tooltips": "TLDR", "sanctum": "sanctum", "stash-ninja": "stash", "filterspoon" : "lootfilter", "item-info": "iteminfo", "statlas": "statlas", "anoints": "anoints", "addons": "addons", "runeshaping": "runeshaping"}
	feature_check2 := {"item-info": 1, "mapping tracker": 1, "map-info": 1, "statlas": 1, "runeshaping": 1}, cDisabled := settings.general.cDisabled

	If vars.general.safe_mode
		vars.settings.x_anchor := vars.settings.xMargin, vars.settings.ySelection := fHeight + xMargin
	Else For index, val in vars.settings.sections
	{
		If (val = "general") || (val = "screen-checks") && !IsNumber(vars.pixelsearch.gamescreen.x1) || !vars.log.file_location && InStr("mapping tracker, actdecoder", val)
		|| vars.client.stream && InStr("item-info, map-info, filterspoon", val) || (val = "addons") && !FileExist("add-ons")
			Continue
		color := (val = "updater" && IsNumber(vars.update.1) && vars.update.1 < 0) ? " cRed" : (val = "updater" && IsNumber(vars.update.1) && vars.update.1 > 0) ? " cLime" : ""
		color := feature_check[val] && !settings.features[feature_check[val]] || (val = "clone-frames") && !vars.cloneframes.enabled || (val = "search-strings") && !vars.searchstrings.enabled || (val = "minor qol tools") && !LLK_HasVal(settings.qol, 1) ? " c" cDisabled : color, color := feature_check2[val] && (settings.general.lang_client = "unknown") ? " c" cDisabled : color
		color := (val = "donations" ? " cFFFF00" : (val = "news" && vars.news.unread ? " cLime" : color))
		color := (val = "macros" ? (!Blank(settings.macros.hotkey_fasttravel) || !Blank(settings.macros.hotkey_custommacros) ? " cWhite" : " c" cDisabled) : color)
		color := (val = "exchange" && !(settings.features.exchange + settings.features.async) ? " c" cDisabled : color), active := (val = vars.settings.active || val = "updater" && vars.settings.active = "news")
		If (val = "cheat-sheets")
			For sheet, object in vars.cheatsheets.list
				If object.version && (sheet_check := LLK_HasVal(vars.cheatsheets.samples, sheet, 1,,, 1)) && (object.version < vars.cheatsheets.samples[sheet_check].version)
					color := " cLime"

		Loop, % (vars.linux ? 2 : 1)
		{
			If !main_section && FileExist("img\GUI\settings\" val "*")
			{
				If !vars.pics.settings[val]
					vars.pics.settings[val] := LLK_ImageCache("img\GUI\settings\" val . (val = "client" ? vars.poe_version : "") ".png", dIcon)
				Gui, %GUI_name%: Add, Pic, % (vars.linux && A_Index = 1 ? "Hidden " : "") . (A_Index = 2 ? "xp yp" : "ys x+0") " BackgroundTrans gSettings_menu HWNDhwnd", % "HBitmap:*" vars.pics.settings[val]
			}
			Else Gui, %GUI_name%: Add, Text, % (vars.linux && A_Index = 1 ? "Hidden " : "") . (A_Index = 2 ? "xp yp wp hp" : (main_section = 1 ? "Section x" vars.settings.xMargin " yp" : "xs y+0") " w" section_width " h" fHeight) " BackgroundTrans gSettings_menu HWNDhwnd" color, % " " Lang_Trans("ms_" val, (vars.poe_version && val = "sanctum") ? 2 : 1)

			If (A_Index = 2)
				Break
			If slop
				slop2 := (val = "donations" ? [0, 0, 0, 1] : (index = vars.settings.sections.Count() ? [0, 0, 1, 1] : 0))
			Else slop2 := 0
			Gui, %GUI_name%: Add, Pic, % "xp yp BackgroundTrans HWNDhwnd1", % "HBitmap:" Gui_BackgroundPanel((!main_section ? [hwnd] : hwnd), slop2, radius, (active ? "push FFFF00" : ""), (val = "client" && settings.general.lang_client = "unknown" ? "700000" : cButtons))
			
			If RegExMatch(val, "screen-checks|updater")
				Gui, %GUI_name%: Add, Pic, % (vars.linux ? "Hidden " : "") "xp yp BackgroundTrans HWNDhwnd2", % "HBitmap:" Gui_BackgroundPanel([hwnd], slop2, radius, (active ? "push FFFF00" : ""), (val = "screen-checks" || (val = "updater" && IsNumber(vars.update.1) && vars.update.1 < 0) ? "700000" : "00AA00"))
			Else hwnd2 := ""
		}

		vars.hwnd.settings[val] := hwnd, vars.hwnd.settings["background_"val] := (vars.linux ? hwnd2 : hwnd1), main_section += (main_section ? 1 : 0)
		If !main_section
		{
			vars.hwnd.help_tooltips["settings_selection " val] := (vars.linux ? hwnd : hwnd1)
			If hwnd2
				vars.hwnd.help_tooltips["settings_selection " val "|"] := hwnd2
		}

		If (index = vars.settings.sections.Count())
			Gui, %GUI_name%: Add, Text, % "xs y+0 wp h" fHeight + vars.settings.line1 " BackgroundTrans"
		If (val = "donations")
			main_section := 1
	}
	ControlGetPos, x, yLast_section, w, hLast_section,, ahk_id %hwnd%
	Gui, %GUI_name%: Font, norm

	;if aspect-ratio is wider than officially supported by PoE, show message and force-open the general section
	If !vars.general.safe_mode && !settings.general.warning_ultrawide && (vars.client.h0/vars.client.w0 < (5/12))
	{
		IniWrite, 1, % "ini" vars.poe_version "\config.ini", Versions, ultrawide warning
		settings.general.warning_ultrawide := 1
		If Gui_MsgBox("utrawide warning",, [Lang_Trans("global_ultrawide"), Lang_Trans("global_ultrawide", 2), Lang_Trans("global_ultrawide", 3)],, ["yes", "no"])
		{
			IniWrite, 1, % "ini" vars.poe_version "\config.ini", Settings, black-bar compensation
			IniWrite, general, % "ini" vars.poe_version "\config.ini", versions, reload settings
			KeyWait, LButton
			Reload
			ExitApp
		}
	}

	If vars.settings.restart
		section := vars.settings.restart

	vars.settings.active0 := section
	Settings_ScreenChecksValid() ;check if 'screen-checks' section needs to be highlighted red

	Settings_menu2(section, mode, sub_section)
	Gui, %GUI_name%: Margin, % vars.settings.xMargin, 0
	Gui, %GUI_name%: Add, Text, % "Section xs x" vars.settings.x_anchor " y+0 w" settings.general.fWidth * vars.settings.min_width " h" vars.settings.spacing " BackgroundTrans"
	Gui, %GUI_name%: Show, % "NA AutoSize x10000 y10000"
	ControlFocus,, % "ahk_id "vars.hwnd.settings.general
	WinGetPos,,, w, h, % "ahk_id "vars.hwnd.settings.main

	If WinExist("ahk_id " vars.hwnd.help_tooltips.main)
		Gui, % Gui_Name(vars.hwnd.help_tooltips.main) ":+Owner" vars.hwnd.settings.main

	GuiControl, Move, % vars.hwnd.settings.winbar, % "w" w
	GuiControl, Move, % vars.hwnd.settings.winx, % "x" w - settings.general.fWidth * 2.5
	Gui, %GUI_name%: Margin, 0, 0

	If (cBorder_check != cButtons "|" cButtons2)
		cBorder_check := cButtons "|" cButtons2, cBorder := RGB_Max(cButtons, cButtons2)

	If !vars.linux
		Gui, %GUI_name%: Add, Pic, % "x0 y0", % "HBitmap:" Gui_BackgroundPanel(vars.hwnd.settings.main, slop, 2*settings.general.radius)
	WinSet, Redraw,, % "ahk_id " vars.hwnd.settings.main
	Sleep 50

	If (vars.settings.x != "") && (vars.settings.y != "")
		vars.settings.x := (vars.settings.x + w > vars.monitor.x + vars.monitor.w) ? vars.monitor.x + vars.monitor.w - w - 1 : vars.settings.x
		, vars.settings.y := (vars.settings.y + h > vars.monitor.y + vars.monitor.h) ? vars.monitor.y + vars.monitor.h - h : vars.settings.y
	Else vars.settings.x := vars.monitor.x + vars.monitor.w/2 - w/2, vars.settings.y := vars.monitor.y + vars.monitor.h/8

	Gui, %GUI_name%: Show, % "NA x" vars.settings.x " y" vars.settings.y
	LLK_Overlay(vars.hwnd.settings.main, "show", NA, GUI_name), LLK_Overlay(hwnd_old, "destroy")
	vars.settings.w := w, vars.settings.h := h, vars.settings.restart := vars.settings.wait := ""

	If animate && settings.general.animations.enable
		Gui_Animate("open", vars.hwnd.settings.main)
}

Settings_menu2(section, mode := 0, sub_section := "") ;mode parameter used when manually calling this function to refresh the window
{
	local
	global vars, settings

	Switch section
	{
		Case "anoints":
			Settings_anoints()
		Case "general":
			Settings_general()
		Case "actdecoder":
			Settings_actdecoder()
		Case "addons":
			If sub_section
				vars.addons.list[sub_section].func.Settings_Open()
			Else Settings_addons(mode)
		Case "betrayal-info":
			Settings_betrayal()
		Case "cheat-sheets":
			Settings_cheatsheets()
		Case "client":
			Settings_client()
		Case "clone-frames":
			Settings_cloneframes()
		Case "donations":
			Settings_donations()
		Case "notifications":
			Settings_notifications()
		Case "exchange":
			Settings_exchange()
		Case "tldr-tooltips":
			Settings_TLDR()
		Case "filterspoon":
			Settings_lootfilter()
		Case "hotkeys":
			If !mode
				Init_hotkeys() ;reload settings from ini when accessing this section (makes it easier to discard unsaved settings if apply-button wasn't clicked)
			Settings_hotkeys()
		Case "item-info":
			Settings_iteminfo()
		Case "leveling tracker":
			Settings_leveltracker()
		Case "macros":
			Settings_macros()
		Case "mapping tracker":
			Settings_maptracker()
		Case "map-info":
			Settings_mapinfo()
		Case "minor qol tools":
			Settings_qol()
		Case "news":
			Settings_news()
		Case "runeshaping":
			Settings_runeshaping()
		Case "sanctum":
			Settings_sanctum()
		Case "screen-checks":
			Settings_screenchecks()
		Case "search-strings":
			Init_searchstrings()
			Settings_searchstrings()
		Case "stash-ninja":
			Settings_stash()
		Case "statlas":
			Settings_statlas()
		Case "updater":
			Settings_updater()
	}
}

Settings_menuClose(activate := 1)
{
	local
	global vars, settings

	KeyWait, LButton
	If (vars.settings.active = "hotkeys")
		Init_hotkeys()
	If settings.general.animations.enable
		Gui_Animate("close", vars.hwnd.settings.main)

	LLK_Overlay(vars.hwnd.settings.main, "destroy"), vars.settings.active := "", vars.hwnd.Delete("settings"), vars.settings.mapinfo_search := ""
	If !settings.general.dev && activate
		WinActivate, ahk_group poe_window
}

Settings_news()
{
	local
	global vars, settings, db, json
	static fSize, colors := [" cYellow", " cFF8000", " cRed"]

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		For key, val in vars.pics.news
			DeleteObject(val)
		vars.pics.news := {"bullet": LLK_ImageCache("img\GUI\bullet_diamond.png",, settings.general.fHeight - 2)}
	}

	If settings.general.dev
		vars.news.file := json.Load(LLK_FileRead("data\announcements.json"))
	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, margin := settings.general.fWidth//2, news := vars.news
	Gui, %GUI%: Add, Text, % "Section x" x_anchor " y" vars.settings.ySelection " BackgroundTrans", % Lang_Trans("m_news_recent")
	For index, array in news.file.messages
	{
		timestamp := StrReplace(StrReplace(StrReplace(array.1.stamp, "-"), " "), ":"), topic := array.1.topic, color := colors[array.1.priority]
		now := A_NowUTC, days := hours := 0
		EnvSub, now, timestamp, minutes
		While (now >= 1440)
			now -= 1440, days += 1
		While (now >= 60)
			now -= 60, hours += 1

		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "Section xs y+" margin * 2 . color  " BackgroundTrans", % Trim((days ? days "d, " : "") . (hours ? hours "h" : "") . (days ? "" : (hours ? ", " : "") . (now ? now "m" : "")), " ,") " ago: " topic
		Gui, %GUI%: Font, norm

		For index, line in array
			If (index != 1)
			{
				Gui, %GUI%: Add, Pic, % "Section xs y+" margin " BackgroundTrans", % "HBitmap:*" vars.pics.news.bullet
				Gui, %GUI%: Add, Text, % "ys x+0 w" settings.general.fWidth * 35 " BackgroundTrans", % line
			}
	}

	If vars.news.unread
	{
		IniWrite, % """" (vars.news.last_read := vars.news.file.timestamp) """", % "ini\config.ini", % "versions", % "announcement"
		vars.news.unread := 0

		If WinExist("ahk_id " vars.hwnd.radial.main)
			LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
	}
	GuiControl, % "+cWhite", % vars.hwnd.settings.news
}

Settings_notifications()
{
	local
	global vars, settings
	static fSize, wDuration, wList, wHideout, wTiers, wFont, DDL, wDDL

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight
	cDisabled := settings.general.cDisabled
	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_duration") " ", Lang_Trans("global_opacity",,, 1) " "], fSize, wDuration, hDuration,,, 0)
		LLK_PanelDimensions([Lang_Trans("global_font",,, 1) " ", Lang_Trans("global_position") " "], fSize, wFont, hFont,,, 0)

		dimensions := []
		For i, v in ["", 2]
			For index, val in settings.notifications["event_list" v]
				If (val != "hideout")
					dimensions.Push(Lang_Trans(i = 1 ? "mechanic_" val : "notification_" val))

		LLK_PanelDimensions(dimensions, fSize, wList, hList)
		LLK_PanelDimensions([Lang_Trans("mechanic_hideout")], fSize, wHideout, hHideout)
		LLK_PanelDimensions([Lang_Trans("global_tiers", 1), Lang_Trans("global_tiers", 2), Lang_Trans("global_tiers", 3)], fSize, wTiers, hTiers)
		wList := Max(wList, wHideout + 3 * wTiers), DDL := []

		For index, val in ["top", "bottom", "left", "right"]
			DDL.Push(Lang_Trans("m_general_pos" val))
		LLK_PanelDimensions(DDL, fSize, wDDL, hDDL), wDDL := Max(wDDL, 2*fHeight + 3*fWidth)
	}

	If (changes := vars.help.settings["recentchanges notifications"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges notifications",, 1)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section " (changes ? "xs y+" vars.settings.spacing : "x" x_anchor " y" vars.settings.ySelection) " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs w" wFont " Center", Lang_Trans("global_font",,, 1),,, [slop, 0, 0, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_notifications2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" wDDL - 2*fHeight " Center gSettings_notifications2", settings.notifications.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_notifications2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, 0],,, cButtons)

	Gui_Label(GUI, "xs y+0 w" wFont " Center", Lang_Trans("global_position"),,, [0, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 yp w" wDDL " Center gSettings_notifications2", DDL[settings.notifications.position], "settings_map-events position", "hwnd.settings.position_notifications", [0, 0, 0, slop],,, cButtons)
	vars.ddl.position_notifications := {"cHWND": vars.hwnd.settings.position_notifications, "current": DDL[settings.notifications.position], "list": DDL.Clone(), "color": cButtons, "fSize": fSize}

	For index, val in ["duration", "opacity"]
		Gui_Label(GUI, (index = 1 ? "Section ys" : "xs y+0") " w" wDuration " Center", Lang_Trans("global_" val,,, 1),,, [(slop && A_Index = 1), 0, (slop && A_Index = 2), 0])
		, Gui_Label(GUI, "ys yp x+0 w" 3*fWidth " Center gSettings_notifications2", settings.notifications[val], "settings_slider general" handle, "hwnd.settings." val, [0, (slop && A_Index = 1), 0, (slop && A_Index = 2)],,, cButtons), handle .= "|"

	mechanics := {}, handle := ""
	For index, val in settings.notifications.event_list
		mechanics[Lang_Trans("mechanic_" val)] := val

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_notifications_label")
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Pic, % "ys hp w-1 HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.global.help
	vars.hwnd.help_tooltips["settings_notifications events about"] := hwnd

	If vars.poe_version
		Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " cYellow BackgroundTrans", % "poe 2 doesn't have notable in-game events (as far as i know)"
	For key, val in mechanics
	{
		Gui_Label(GUI, "Section xs w" (val = "hideout" ? wHideout : wList) " gSettings_notifications2", " " key, "settings_map-events enable event" handle, "hwnd.settings.enable_" val, [slop, 0, slop, 0],,, cButtons, settings.notifications.events[val])
		If (val = "hideout")
			Loop 3
				Gui_Label(GUI, "ys x+0 w" wTiers " Center gSettings_notifications2", Lang_Trans("global_tiers", A_Index), "settings_map-events hideout tiers" handle_tiers, "hwnd.settings.hideouttier_" A_Index,,,, cButtons, (settings.notifications.events.hideout && settings.notifications.events["hideout_t" A_Index])), handle_tiers .= "|"

		For i, v in ["", 1]
			Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_notifications2",, "settings_generic color double" v . handle, "hwnd.settings.color" v "_" val, (i = 1 ? 0 : [0, slop, 0, slop]),, "push 000000", settings.notifications["color" v "_" val]), handle .= "|"
	}

	features := {}, names := {"lootfilter": Lang_Trans("ms_filterspoon"), "updater": Lang_Trans("ms_updater")}, enabled := 0
	For index, val in settings.notifications.event_list2
		features[Lang_Trans("notification_" val)] := val, enabled += (settings.features[val] ? 1 : 0)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_notifications_label2")
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Pic, % "ys hp w-1 HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.global.help
	vars.hwnd.help_tooltips["settings_notifications features about"] := hwnd

	For key, val in features
	{
		enabled := (settings.features[val] || val = "updater" && (settings.updater.update_check || settings.general.dev))
		tooltip := (enabled ? "settings_map-events enable notification" handle : "settings_notifications disabled" handle_disabled)
		Gui_Label(GUI, "Section xs w" wList " c" (enabled ? (settings[val].notify ? "Lime" : cDisabled) " gSettings_notifications2" : cDisabled), " " key, tooltip, "hwnd.settings.feature_" val, [slop, 0, slop, 0],,, cButtons)

		tooltip := (enabled ? "settings_generic color double" handle : "settings_notifications disabled" handle_disabled "|")
		Gui_Label(GUI, "ys x+0 w" fHeight . (enabled ? " gSettings_notifications2" : ""),, tooltip, "hwnd.settings.color_" val,,, "push 000000", (enabled ? settings.notifications["color_" val] : ""))

		tooltip := (enabled ? "settings_generic color double1" handle : "settings_notifications disabled" handle_disabled "||")
		Gui_Label(GUI, "ys x+0 w" fHeight . (enabled ? " gSettings_notifications2" : ""),, tooltip, "hwnd.settings.color1_" val, [0, slop, 0, slop],, "push 000000", (enabled ? settings.notifications["color1_" val] : ""))
		handle .= "|", handle_disabled := handle_disabled . (enabled ? "" : "|||")

		Gui, %GUI%: Add, Text, % "ys hp BackgroundTrans" (enabled ? "" : " c" cDisabled), % names[val]
	}
}

Settings_notifications2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !RegExMatch(check, "i)font_|duration|opacity")
	{
		KeyWait, LButton
		KeyWait, RButton
	}
	Switch
	{
		Case InStr(check, "font_"):
			While GetKeyState("LButton", "P")
			{
				settings.notifications.fSize := (control = "reset" ? settings.general.fSize * 2 : settings.notifications.fSize + (control = "minus" && settings.notifications.fSize > 6 ? - 1 : 1))
				GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.notifications.fSize
				Sleep, 100
			}
			IniWrite, % settings.notifications.fSize, % "ini" vars.poe_version "\notifications.ini", settings, font-size

		Case InStr(check, "enable_"):
			If (vars.system.click = 2)
			{
				Notification(control)
				Return
			}
			If !(type := (LLK_HasVal(settings.notifications.event_list, control) ? "events" : (LLK_HasVal(settings.notifications.event_list2, control) ? "features" : "")))
				Return
			IniWrite, % (settings.notifications[type][control] := !settings.notifications[type][control]), % "ini" vars.poe_version "\notifications.ini", % type, % control
			GuiControl, % "+c" (settings.notifications[type][control] ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			If (control != "hideout")
				Return
			If settings.notifications.events.hideout && !(settings.notifications.events.hideout_t1 + settings.notifications.events.hideout_t2 + settings.notifications.events.hideout_t3)
				IniWrite, % (settings.notifications.events.hideout_t1 := 1), % "ini" vars.poe_version "\notifications.ini", events, % "hideout T1"
			Loop 3
			{
				GuiControl, % "+c" (settings.notifications.events.hideout && settings.notifications.events["hideout_t" A_Index] ? "Lime" : settings.general.cDisabled), % vars.hwnd.settings["hideouttier_" A_Index]
				GuiControl, % "movedraw", % vars.hwnd.settings["hideouttier_" A_Index]
			}

		Case InStr(check, "feature_"):
			If (vars.system.click = 2)
			{
				Notification(control)
				Return
			}
			Else
			{
				If (control = "lootfilter")
					IniWrite, % (enabled := settings.lootfilter.notify := (!settings.lootfilter.notify ? 4 : 0)), % "ini" vars.poe_version "\lootfilter.ini", settings, sync notification
				Else If (control = "updater")
					IniWrite, % (enabled := settings.updater.notify := !settings.updater.notify), % "ini\config.ini", settings, update notification
				GuiControl, % "+c" (enabled ? "Lime" : settings.general.cDisabled), % cHWND
				GuiControl, % "movedraw", % cHWND
			}

		Case InStr(check, "hideouttier_"):
			If !settings.notifications.events.hideout
				Return
			IniWrite, % (settings.notifications.events["hideout_t" control] := !settings.notifications.events["hideout_t" control]), % "ini" vars.poe_version "\notifications.ini", events, % "hideout T" control
			GuiControl, % "+c" (settings.notifications.events["hideout_t" control] ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
			If !(settings.notifications.events.hideout_t1 + settings.notifications.events.hideout_t2 + settings.notifications.events.hideout_t3)
			{
				IniWrite, % (settings.notifications.events.hideout := 0), % "ini" vars.poe_version "\notifications.ini", events, % "hideout"
				GuiControl, % "+c" settings.general.cDisabled, % vars.hwnd.settings["enable_hideout"]
				GuiControl, % "movedraw", % vars.hwnd.settings["enable_hideout"]
			}

		Case RegexMatch(check, "^color"):
			If (vars.system.click = 1)
				rgb := RGB_Picker(settings.notifications["color" (InStr(check, "1") ? "1" : "") "_" control])
			If (vars.system.click = 1) && Blank(rgb)
				Return
			Else If (vars.system.click = 2)
				rgb := (InStr(check, "1") ? "FFFFFF" : (LLK_HasVal(settings.notifications.event_list, control) ? "FF0000" : "0000FF"))

			IniWrite, % """" (settings.notifications["color" (InStr(check, "1") ? "1" : "") "_" control] := rgb) """", % "ini" vars.poe_version "\notifications.ini", settings, % (InStr(check, "1") ? "background-color " : "text-color ") . control
			Settings_menu()

		Case RegexMatch(check, "i)(duration|opacity)"):
			input := Gui_Slider(cHWND, [(check = "duration" ? 3 : 1), settings.notifications[check], (check = "duration" ? 10 : 5)], 20)
			If (settings.notifications[check] != input)
				IniWrite, % (settings.notifications[check] := input), % "ini" vars.poe_version "\notifications.ini", settings, % check

		Case InStr(check, "position_"):
			If Blank(input := Gui_DropDownList(vars.ddl[check], LLK_WinGetPos(cHWND, "array"), "Center", 1)) || IsObject(input) && Blank(input.1 . input.2)
				Return
			vars.ddl[check].current := input.1
			IniWrite, % (settings.notifications.position := input.2), % "ini" vars.poe_version "\notifications.ini", settings, position

		Default:
			LLK_ToolTip("no action")
	}
}

Settings_qol()
{
	local
	global vars, settings
	static fSize, wFont, wDuration, wPosition, wTiers, wHotkey, wControl, wEnable, wAlarm, wColor, wNotepad, features, wFiller, wFiller2, wFiller3, wFiller4, wFiller5, wQuickPob, wMode, wPath, wCalibrate

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, yMax := 0, slop := settings.general.slop, cButtons := settings.general.cButtons, cDisabled := settings.general.cDisabled
	fHeight := settings.general.fHeight, fWidth := settings.general.fWidth, cButtons2 := settings.general.cButtons2, radius := settings.general.radius
	vars.settings.quickpob_alt_provisional := settings.quickpob.hotkey_alt, vars.settings.quickpob_ctrl_provisional := settings.quickpob.hotkey_ctrl

	If (fSize != settings.general.fSize) || (features != settings.qol.alarm "|" settings.qol.notepad)
	{
		fSize := settings.general.fSize, features := settings.qol.alarm "|" settings.qol.notepad
		LLK_PanelDimensions([Lang_Trans("global_enable")], fSize, wEnable, h)
		LLK_PanelDimensions([Lang_Trans("global_hotkey",,, 1) " ", Lang_Trans("global_save") " ", Lang_Trans("global_mode") " ", Lang_Trans("global_folder") " ", Lang_Trans("global_scan", 3) " "], fSize, wHotkey, h,,, 0), wHotkey := Max(wHotkey, wEnable)
		LLK_PanelDimensions([Lang_Trans("global_ctrl"), Lang_Trans("global_alt")], fSize, wControl, h)
		LLK_PanelDimensions([Lang_Trans("m_qol_alarm",,, 1)], fSize, wAlarm, h)
		LLK_PanelDimensions([Lang_Trans("global_font",,, 1) " ", (settings.qol.notepad ? Lang_Trans("global_opacity",,, 1) " " : "")], fSize, wFont, h,,, 0), wFont := Max(wFont, wEnable)
		LLK_PanelDimensions([Lang_Trans("global_color", 2,, 1) " "], fSize, wColor, h,,, 0)
		LLK_PanelDimensions([Lang_Trans("m_qol_notepad",,, 1)], fSize, wNotepad, h)
		LLK_PanelDimensions([Lang_Trans("m_qol_quickpob")], fSize, wQuickPob, h)
		LLK_PanelDimensions([Lang_Trans("global_full"), Lang_Trans("global_compact")], fSize, wMode, h)
		LLK_PanelDimensions([Lang_Trans("global_calibrate", 3)], fSize, wCalibrate, h)

		target_width := Max((settings.qol.notepad ? wEnable + wNotepad : 0), (settings.qol.alarm ? wEnable + wAlarm : 0), wFont + 4*fHeight + 3*fWidth + wColor, (settings.qol.notepad ? wFont + 6*fHeight : 0))
		If (wEnable + wAlarm < target_width)
			wAlarm := target_width - wEnable

		If (wFont + 4*fHeight + 3*fWidth + wColor < target_width)
			wFiller := target_width - (wFont + 4*fHeight + 3*fWidth + wColor)
		Else wFiller := 0

		If (wEnable + wNotepad < target_width)
			wNotepad := target_width - wEnable

		If (wFont + 6*fHeight < target_width)
			wFiller2 := target_width - (wFont + 6*fHeight)
		Else wFiller2 := 0

		target_width := Max(wEnable + wQuickPob, wHotkey + 4.5*wControl, wHotkey + 2*wMode)
		If (wEnable + wQuickPob < target_width)
			wQuickPob := target_width - wEnable

		If (wHotkey + 4.5*wControl < target_width)
			wFiller3 := target_width - (wHotkey + 4.5*wControl)
		Else wFiller3 := 0

		If (wHotkey + 2*wMode < target_width)
			wFiller4 := target_width - (wHotkey + 2*wMode)
		Else wFiller4 := 0

		If (wHotkey + wCalibrate < target_width)
			wFiller5 := target_width - (wHotkey + wCalibrate)
		Else wFiller5 := 0

		wPath := target_width - wHotkey
	}

	If (changes := vars.help.settings["recentchanges minor qol"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges minor qol",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0]), quickpob := settings.qol.quickpob
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, !quickpob, 0, !quickpob],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Minor-Features"}

	If quickpob
		hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"

	hwnd := Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" wEnable " Center gSettings_qol2", Lang_Trans("global_enable"), "settings_alarm enable", "hwnd.settings.enable_alarm", [slop, 0, (slop && !settings.qol.alarm), 0],,, cButtons, settings.qol.alarm).text
	Gui_Label(GUI, "ys x+0" (settings.qol.alarm ? " w" wAlarm : " c" cDisabled), " " Lang_Trans("m_qol_alarm",,, 1) " ", "settings_alarm enable|",, [0, slop, 0, (slop && !settings.qol.alarm)])

	If settings.qol.alarm
	{
		Gui_Label(GUI, "Section xs y+0 w" wFont " Center", Lang_Trans("global_font",,, 1),,, [0, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_qol2", "–", "settings_font-size", "hwnd.settings.alarmfont_minus",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_qol2", settings.alarm.fSize, "settings_font-size|", "hwnd.settings.alarmfont_reset",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_qol2", "+", "settings_font-size||", "hwnd.settings.alarmfont_plus",,,, cButtons)

		Gui_Label(GUI, "ys x+0 w" wColor " Center", Lang_Trans("global_color", 2,, 1))

		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_qol2",, "settings_generic color double", "hwnd.settings.color_alarm",,, "push 000000", settings.alarm.color)
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_qol2",, "settings_generic color double1", "hwnd.settings.color_alarm1", [0, 0, 0, (slop && !wFiller)],, "push 000000", settings.alarm.color1)

		If wFiller
			Gui_Label(GUI, "ys x+0 w" wFiller,,,,,,, cButtons2)
	}

	Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" wEnable " Center gSettings_qol2", Lang_Trans("global_enable"), "settings_notepad enable", "hwnd.settings.enable_notepad", [slop, 0, (slop && !settings.qol.notepad), 0],,, cButtons, settings.qol.notepad)
	Gui_Label(GUI, "ys x+0" (settings.qol.notepad ? " w" wNotepad : " c" cDisabled), " " Lang_Trans("m_qol_notepad",,, 1) " ", "settings_notepad enable|",, [0, slop, 0, (slop && !settings.qol.notepad)])

	If settings.qol.notepad
	{
		Gui_Label(GUI, "Section xs y+0 w" wFont " Center", Lang_Trans("global_font",,, 1))
		Gui_Label(GUI, "ys x+0 w" fHeight " Center", "–", "settings_font-size|||", "hwnd.settings.notepadfont_minus",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_qol2", settings.notepad.fSize, "settings_font-size||||", "hwnd.settings.notepadfont_reset",,,, cButtons)
		Gui_Label(GUI, "ys x+0 w" fHeight " Center", "+", "settings_font-size|||||", "hwnd.settings.notepadfont_plus",,,, cButtons)

		Gui_Label(GUI, "ys x+0 w" wColor " Center", Lang_Trans("global_color", 2,, 1), "settings_notepad default color")
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_qol2",, "settings_generic color double|", "hwnd.settings.color_notepad",,, "push 000000", settings.notepad.color)
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_qol2",, "settings_generic color double1|", "hwnd.settings.color_notepad1",,, "push 000000", settings.notepad.color1)

		If wFiller
			Gui_Label(GUI, "ys x+0 w" wFiller,,,,,,, cButtons2)

		Gui_Label(GUI, "Section xs y+0 w" wFont " Center", Lang_Trans("global_opacity",,, 1), "settings_notepad opacity",, [0, 0, slop, 0]), handle := "|"
		Loop 6
			Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_qol2", A_Index - 1, "settings_notepad opacity" handle, "hwnd.settings.notepadopac_" A_Index - 1, [0, 0, 0, (slop && A_Index = 6 && !wFiller2)],,, cButtons, [(settings.notepad.trans = A_Index - 1), "White"])
			, handle .= "|"

		If wFiller2
			Gui_Label(GUI, "ys x+0 w" wFiller2,,,, [0, 0, 0, slop],,, cButtons2)
	}

	If vars.client.stream
		Return

	If !vars.poe_version
		Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" wEnable " Center gSettings_qol2", Lang_Trans("global_enable"), "settings_lab enable", "hwnd.settings.enable_lab", [slop, 0, slop, 0],,, cButtons, settings.qol.lab)
		, Gui_Label(GUI, "ys x+0" (!settings.qol.lab ? " c" cDisabled : ""), " " Lang_Trans("m_qol_lab",,, 1) " ", "settings_lab enable|",, [0, slop, 0, slop])

	Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" wEnable " Center gSettings_qol2", Lang_Trans("global_enable"), "settings_quickpob enable", "hwnd.settings.enable_quickpob", [slop, 0, (slop && !settings.qol.quickpob), 0],,, cButtons, settings.qol.quickpob)
	Gui_Label(GUI, "ys x+0" (settings.qol.quickpob ? " w" wQuickPob : " c" cDisabled), " " Lang_Trans("m_qol_quickpob") " ", "settings_quickpob enable|",, [0, slop, 0, (slop && !settings.qol.quickpob)])

	If settings.qol.quickpob
	{
		Gui_Label(GUI, "Hidden Section xs y+0 w" wHotkey " Center cRed gSettings_qol2", Lang_Trans("global_save"),, ["hwnd.settings.quickpob_save", "_bar"],,, "push FF0000", cButtons)
		Gui_Label(GUI, "xp yp w" wHotkey " Center", Lang_Trans("global_hotkey",,, 1),, ["hwnd.settings.quickpob_label", "_bar"])

		For index, val in ["ctrl", "alt"]
			Gui_Label(GUI, "ys x+0 w" wControl " Center gSettings_qol2", Lang_Trans("global_" val),, "hwnd.settings.quickpob_" val,,,, cButtons, settings.quickpob["hotkey_" val])

		Gui_Label(GUI, "ys x+0 w" 2.5*wControl,, "settings_hotkeys formatting",,,,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 4
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center cBlack gSettings_qol2 HWNDhwnd1", % settings.quickpob.hotkey
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings.quickpob_hotkey := hwnd1, Gui_AddTooltip(hwnd1, "settings_hotkeys formatting")

		If wFiller3
			Gui_Label(GUI, "ys x+0 w" wFiller3 " h" 2*fHeight - 2,,,,,,, cButtons2)

		Gui_Label(GUI, "Section xs y+0 w" wHotkey " Center", Lang_Trans("global_scan", 3),, "hwnd.settings.quickpob_snip_label",,,,, [settings.quickpob.snip_offset, "FFFF00"])
		Gui_Label(GUI, "ys x+0 w" wCalibrate " Center gSettings_qol2", Lang_Trans("global_calibrate", 3), "settings_quickpob snip offset", "hwnd.settings.quickpob_snip",,,, cButtons)

		If wFiller5
			Gui_Label(GUI, "ys x+0 w" wFiller5,,,,,,, cButtons2)

		Gui_Label(GUI, "Section xs y+0 w" wHotkey " Center", Lang_Trans("global_mode"))
		For index, val in ["full", "compact"]
			Gui_Label(GUI, "ys x+0 w" wMode " Center gSettings_qol2", Lang_Trans("global_" val), "settings_quickpob mode " val, "hwnd.settings.quickpob_" val,,,, cButtons, [(settings.quickpob.mode = val), "White"])

		If wFiller4
			Gui_Label(GUI, "ys x+0 w" wFiller4,,,,,,, cButtons2)

		Gui_Label(GUI, "Section xs y+0 w" wHotkey " Center", Lang_Trans("global_folder"),,, [0, 0, slop, 0],,,, [settings.quickpob.exe.1, "FFFF00"])

		Gui, %GUI%: Font, % "s" settings.general.fSize - 4
		path := SubStr(settings.quickpob.exe.1, 1, InStr(settings.quickpob.exe.1, "\",, 0) - 1), path := (StrLen(path) > 30 ? SubStr(path, 1, 30) "..." : path)
		label := (settings.quickpob.exe.1 ? LLK_StringCase(path) : Lang_Trans("global_setup", 2))
		Gui_Label(GUI, "ys x+0 w" wPath " hp-2 Center 0x200 gSettings_qol2", label, "settings_quickpob locate install", "hwnd.settings.locate_install", [0, 0, 0, slop],,, cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize
	}
}

Settings_qol2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1), control1 := SubStr(check, 1, InStr(check, "_") - 1)
	If !RegexMatch(check, "i)font_|quickpob_snip")
		KeyWait, LButton

	If InStr(check, "enable_")
	{
		If (control = "lab" && settings.general.lang_client = "unknown")
			Return
		IniWrite, % (settings.qol[control] := !settings.qol[control]), % "ini" vars.poe_version "\qol tools.ini", features, % control
		If (control = "alarm") && !settings.qol.alarm
			vars.alarm.timestamp := "", LLK_Overlay(vars.hwnd.alarm.main, "destroy")
		If (control = "notepad") && WinExist("ahk_id " vars.hwnd.radial.main)
			LLK_Overlay(vars.hwnd.radial.main, "destroy"), vars.hwnd.radial.main := ""
		If (control = "notepad") && !settings.qol.notepad
		{
			LLK_Overlay(vars.hwnd.notepad.main, "destroy"), vars.hwnd.notepad.main := ""
			For key, val in vars.hwnd.notepad_widgets
				LLK_Overlay(val, "destroy")
			vars.hwnd.notepad_widgets := {}, vars.notepad_widgets := {}
		}
		If (control = "quickpob") && !Blank(settings.quickpob.hotkey)
		{
			Hotkey, IfWinActive, % "ahk_group poe_window"
			Hotkey, % Hotkeys_Convert((settings.quickpob.hotkey_alt ? "!" : "") . (settings.quickpob.hotkey_ctrl ? "^" : "") . settings.quickpob.hotkey), QuickPob, % (settings.qol[control] ? "On" : "Off")
		}
		Settings_menu("minor qol tools")
	}
	Else If InStr(check, "color_")
	{
		If (vars.system.click = 1)
			picked_rgb := RGB_Picker(settings[(SubStr(control, 0) = "1") ? SubStr(control, 1, -1) : control]["color" (InStr(control, "1") ? "1" : "")])
		If (vars.system.click = 1) && Blank(picked_rgb)
			Return
		Else
		{
			If InStr(check, "1")
				control := StrReplace(control, "1"), settings[control].color1 := (vars.system.click = 1) ? picked_rgb : "000000"
			Else settings[control].color := (vars.system.click = 1) ? picked_rgb : "FFFFFF"
		}
		IniWrite, % """" settings[control]["color" (InStr(check, "1") ? "1" : "")] """", % "ini" vars.poe_version "\qol tools.ini", % control, % (InStr(check, "1") ? "background " : "font-") "color"
		Settings_menu("minor qol tools")
		If (control = "notepad")
		{
			Notepad_Reload()
			For key, val in vars.hwnd.notepad_widgets
					Notepad_Widget(key)
			If WinExist("ahk_id " vars.hwnd.notepad.main)
				Notepad("save"), Notepad()
		}
		If (control = "alarm") && vars.alarm.toggle
			Alarm()
	}
	Else If InStr(check, "font_")
	{
		control1 := StrReplace(control1, "font")
		While GetKeyState("LButton")
		{
			If (control = "minus") && (settings[control1].fSize > 6)
				settings[control1].fSize -= 1
			Else If (control = "reset")
				settings[control1].fSize := Round(settings.general.fSize * 1.5)
			Else If (control = "plus")
				settings[control1].fSize += 1
			GuiControl, text, % vars.hwnd.settings[control1 "font_reset"], % settings[control1].fSize
			If (control = "reset")
				Break
			Sleep 100
		}
		LLK_FontDimensions(settings[control1].fSize, height, width), settings[control1].fWidth := width, settings[control1].fHeight := height
		IniWrite, % settings[control1].fSize, % "ini" vars.poe_version "\qol tools.ini", % control1, font-size
		If (control1 = "notepad") && WinExist("ahk_id "vars.hwnd.notepad.main)
			Notepad("save"), Notepad()
		If (control1 = "notepad") && vars.hwnd.notepad_widgets.Count()
			For key, val in vars.hwnd.notepad_widgets
				Notepad_Widget(key)
		If (control1 = "alarm") && vars.alarm.toggle
			Alarm()
	}
	Else If InStr(check, "opac_")
	{
		control1 := SubStr(control1, 1, InStr(control1, "opac") - 1)
		GuiControl, +cWhite, % vars.hwnd.settings[control1 "opac_" settings[control1].trans]
		GuiControl, movedraw, % vars.hwnd.settings[control1 "opac_" settings[control1].trans]
		settings[control1].trans := control
		IniWrite, % settings[control1].trans, % "ini" vars.poe_version "\qol tools.ini", % control1, transparency
		GuiControl, +cLime, % vars.hwnd.settings[control1 "opac_" settings[control1].trans]
		GuiControl, movedraw, % vars.hwnd.settings[control1 "opac_" settings[control1].trans]
		If (control1 = "notepad") && vars.hwnd.notepad_widgets.Count()
			For key, val in vars.hwnd.notepad_widgets
				WinSet, Transparent, % (key = "notepad_reminder_feature") ? 250 : 50 * settings.notepad.trans, % "ahk_id "val
	}
	Else If (check = "locate_install")
	{
		WinGet, pob_windows, List, % "ahk_exe " settings.quickpob.exe.2
		If (pob_windows > 1)
		{
			LLK_ToolTip(Lang_Trans("quickpob_multi"), 2,,,, "Red")
			Return
		}
		WinGet, pob_path, ProcessPath, % "ahk_exe " settings.quickpob.exe.2
		If !pob_path
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "FF8000")
		Else If Gui_MsgBox("pob path", Lang_Trans("m_qol_findpob"), [Lang_Trans("m_qol_findpob", 2), "(color:aqua)" LLK_StringCase(pob_path)],, ["yes", "no"], "Center")
		{
			IniWrite, % """" (settings.quickpob.exe.1 := pob_path) """", % "ini" vars.poe_version "\qol tools.ini", quickpob, install folder
			Settings_menu("minor qol tools")
		}
	}
	Else If (check = "quickpob_save")
	{
		input := LLK_ControlGet(vars.hwnd.settings.quickpob_hotkey)
		If !Blank(input) && !Hotkeys_Convert(input)
		{
			LLK_ToolTip(Lang_Trans("m_hotkeys_error"), 1.5,,,, "Red")
			Return
		}
		Hotkey, IfWinActive, % "ahk_group poe_window"
		modifiers := (settings.quickpob.hotkey_alt ? "!" : "") . (settings.quickpob.hotkey_ctrl ? "^" : "")
		modifiers_new := (vars.settings.quickpob_alt_provisional ? "!" : "") . (vars.settings.quickpob_ctrl_provisional ? "^" : "")
		If !Blank(settings.quickpob.hotkey)
			Hotkey, % Hotkeys_Convert(modifiers . settings.quickpob.hotkey), QuickPob, Off
		If !Blank(input)
			Hotkey, % Hotkeys_Convert(modifiers_new . input), QuickPob, On
		Else
		{
			vars.settings.quickpob_alt_provisional := vars.settings.quickpob_ctrl_provisional := 0
			GuiControl, % "+c" settings.general.cDisabled, % vars.hwnd.settings.quickpob_alt
			GuiControl, % "movedraw", % vars.hwnd.settings.quickpob_alt
			GuiControl, % "+c" settings.general.cDisabled, % vars.hwnd.settings.quickpob_ctrl
			GuiControl, % "movedraw", % vars.hwnd.settings.quickpob_ctrl
		}
		IniWrite, % """" (settings.quickpob.hotkey := input) """", % "ini" vars.poe_version "\qol tools.ini", quickpob, hotkey
		IniWrite, % (settings.quickpob.hotkey_alt := vars.settings.quickpob_alt_provisional), % "ini" vars.poe_version "\qol tools.ini", quickpob, alt modifier
		IniWrite, % (settings.quickpob.hotkey_ctrl := vars.settings.quickpob_ctrl_provisional), % "ini" vars.poe_version "\qol tools.ini", quickpob, ctrl modifier
		GuiControl, % "+Hidden", % vars.hwnd.settings.quickpob_save
		GuiControl, % "+Hidden", % vars.hwnd.settings.quickpob_save_bar
		If vars.linux
		{
			GuiControl, % "-Hidden", % vars.hwnd.settings.quickpob_label
			GuiControl, % "-Hidden", % vars.hwnd.settings.quickpob_label_bar
		}
		GuiControl, % "+cBlack", % vars.hwnd.settings.quickpob_hotkey
		GuiControl, % "movedraw", % vars.hwnd.settings.quickpob_hotkey
	}
	Else If (check = "quickpob_hotkey")
	{
		input := LLK_ControlGet(cHWND), modified := (input != settings.quickpob.hotkey)
		GuiControl, % "+c" (modified ? "Red" : "Black"), % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.quickpob_save
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.quickpob_save_bar
		If vars.linux
		{
			GuiControl, % (modified ? "+" : "-") "Hidden", % vars.hwnd.settings.quickpob_label
			GuiControl, % (modified ? "+" : "-") "Hidden", % vars.hwnd.settings.quickpob_label_bar
		}
	}
	Else If (check = "quickpob_snip")
	{
		If !WinExist("ahk_exe " settings.quickpob.exe.2)
		{
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "FF8000")
			KeyWait, LButton
			Return
		}
		WinActivate, % "ahk_exe " settings.quickpob.exe.2
		WinWaitActive, % "ahk_exe " settings.quickpob.exe.2
		SendEvent, {Control down}
		SendEvent, {3}
		SendEvent, {Control up}
		Gui, snip: New, % "-DPIScale +LastFound -Caption +AlwaysOnTop +ToolWindow +E0x02000000 +E0x00080000 HWNDhwnd_snip"
		Gui, snip: Color, Aqua
		WinSet, Trans, 100
		Gui, snip: Show, NA w23 h23

		Gui, zoom: New, -Caption +E0x80000 +E0x20 +LastFound +AlwaysOnTop +ToolWindow +OwnDialogs +Border HWNDzoom
		Gui, zoom: Show, NA

		While GetKeyState("LButton", "P")
		{
			pBitmap := Gdip_BitmapFromScreen(vars.general.xMouse - 9 "|" vars.general.yMouse - 9 "|15|15" )
			hbmBitmap := CreateDIBSection(120, 120), hdcBitmap := CreateCompatibleDC(), obmBitmap := SelectObject(hdcBitmap, hbmBitmap), gBitmap := Gdip_GraphicsFromHDC(hdcBitmap)
			Gdip_SetInterpolationMode(gBitmap, 5), Gdip_DrawImage(gBitmap, pBitmap, 0, 0, 120, 120, 0, 0, 15, 15), UpdateLayeredWindow(zoom, hdcBitmap, vars.general.xMouse + 64, vars.general.yMouse + 64, 120, 120)
			Gdip_DisposeImage(pBitmap), SelectObject(hdcBitmap, obmBitmap), DeleteObject(hbmBitmap), DeleteDC(hdcBitmap), Gdip_DeleteGraphics(gBitmap)

			Gui, snip: Show, % "NA x" vars.general.xMouse - 7 " y" vars.general.yMouse - 7
			Sleep, 50
		}
		WinGetPos, xPob, yPob, wPob, hPob, % "ahk_exe " settings.quickpob.exe.2
		WinGetPos, xSnip, ySnip, wSnip, hSnip, % "ahk_id " hwnd_snip
		IniWrite, % (settings.quickpob.snip_offset := xSnip - (xPob + vars.system.xborder)), % "ini" vars.poe_version "\qol tools.ini", quickpob, snip offset
		Gui, snip: Destroy
		Gui, zoom: Destroy
		QuickPob_Gui("flush")
		GuiControl, % "+cLime", % vars.hwnd.settings.quickpob_snip_label
		GuiControl, % "movedraw", % vars.hwnd.settings.quickpob_snip_label
		WinActivate, % "ahk_id " vars.hwnd.poe_client
	}
	Else If RegexMatch(check, "i)quickpob_(alt|ctrl)")
	{
		input := vars.settings["quickpob_" control "_provisional"] := !vars.settings["quickpob_" control "_provisional"], other := (control = "alt" ? "ctrl" : "alt")
		modified := (input . vars.settings["quickpob_" other "_provisional"] != settings.quickpob["hotkey_" control] . settings.quickpob["hotkey_" other])
		GuiControl, % "+c" (input ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.quickpob_save
		GuiControl, % (modified ? "-" : "+") "Hidden", % vars.hwnd.settings.quickpob_save_bar
	}
	Else If RegExMatch(check, "i)quickpob_(full|compact)")
	{
		IniWrite, % (settings.quickpob.mode := control), % "ini" vars.poe_version "\qol tools.ini", quickpob, mode
		other := (control = "full" ? "compact" : "full")
		GuiControl, % "+cLime", % cHWND
		GuiControl, % "movedraw", % cHWND
		GuiControl, % "+cWhite", % vars.hwnd.settings["quickpob_" other]
		GuiControl, % "movedraw", % vars.hwnd.settings["quickpob_" other]
	}
	Else LLK_ToolTip("no action")
}

Settings_runeshaping()
{
	local
	global vars, settings
	static fSize, wOnOff

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight, fWidth := settings.general.fWidth

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_runeshaping2", " " Lang_Trans("global_enable") " ", "settings_runeshaping enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.runeshaping)

	If settings.features.runeshaping && vars.help.settings["recentchanges rune-ninja"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges rune-ninja",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Rune‐Ninja"}

	If !settings.features.runeshaping
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("global_on"), Lang_Trans("global_off")], fSize, wOnOff, hOnOff)
	}
 
	Gui, %GUI%: Font, underline bold
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_league") " ",,, [slop, 0, slop, 0])
	league := " " Lang_Trans("global_league_" settings.general.league.1) " " Lang_Trans("global_league_" settings.general.league[vars.poe_version ? 3 : 4]) " "
	Gui_Label(GUI, "ys x+0 cLime gSettings_runeshaping2", league, "settings_league selection other", "hwnd.settings.league_select", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_hold_ctrl") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" wOnOff " Center gSettings_runeshaping2", Lang_Trans("global_" (settings.runeshaping.hold_ctrl ? "on" : "off")), "settings_runeshaping hold ctrl", "hwnd.settings.hold_ctrl", [0, slop, 0, slop],,, cButtons, settings.runeshaping.hold_ctrl)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_runeshaping2", " " Lang_Trans("global_troubleshoot") " ", "settings_runeshaping debug", "hwnd.settings.debug", [0, 1, 0, 1],,, cButtons, settings.runeshaping.debug)
	If settings.runeshaping.debug
	{
		Gui_Label(GUI, "Section xs y+" vars.settings.spacing " w" fHeight + 30*fWidth - 2 " Center", Lang_Trans("m_runeshaping_correction",,, 1), "settings_runeshaping dictionary",, [slop, slop, 0, 0])
		Gui, %GUI%: Font, % "s" settings.general.fSize - 4

		Gui, %GUI%: Add, Button, % "Hidden ys hp Default HWNDhwnd gSettings_runeshaping2", ok
		vars.hwnd.settings.ok := hwnd, count := 0

		For index, array in (settings.runeshaping.autocorrect.Count() ? settings.runeshaping.autocorrect : [["", ""]])
			Loop, % (index = settings.runeshaping.autocorrect.MaxIndex() && settings.runeshaping.autocorrect.Count() ? 2 : 1)
			{
				Gui_Label(GUI, "Section xs y+0 w" fHeight " h" fHeight - 2 " Center 0x200", count + 1,,, [0, 0, (slop && A_Index = 2), 0],,, 0)
				Gui, %GUI%: Add, Text, % "ys x+-1 w" settings.general.fWidth * 15 " hp Border BackgroundTrans"
				Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd Lowercase gSettings_runeshaping2", % (A_Index = 1 ? array.1 : "")
				Gui, %GUI%: Add, Text, % "ys x+-1 wp hp Border BackgroundTrans"
				Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd1 gSettings_runeshaping2", % (A_Index = 1 ? array.2 : "")
				vars.hwnd.settings["acInput_" index + (A_Index - 1)] := vars.hwnd.help_tooltips["settings_runeshaping auto-correct input" ac_handle] := hwnd
				vars.hwnd.settings["acOutput_" index + (A_Index - 1)] := vars.hwnd.help_tooltips["settings_runeshaping auto-correct output" ac_handle] := hwnd1
				ac_handle .= "|", count += 1
			}
		Gui, %GUI%: Font, % "s" settings.general.fSize
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_runeshaping2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_runeshaping2", settings.runeshaping.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_runeshaping2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_color", 2) " ",,, [slop, 0, slop, 0])
	For index, val in ["high", "stack", "unknown"]
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_runeshaping2",, "settings_runeshaping color " val, "hwnd.settings.pricecolor_" val, [0, (slop && index = 3), 0, (slop && index = 3)],, "push 000000", settings.runeshaping["color_" val])
}

Settings_runeshaping2(cHWND := "")
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
	{
		KeyWait, LButton
		KeyWait, RButton
		KeyWait, Enter
	}

	Switch
	{
		Case (check = "enable"):
		IniWrite, % (settings.features.runeshaping := !settings.features.runeshaping), % "ini" vars.poe_version "\config.ini", features, enable rune-ninja
		Settings_menu("runeshaping")
		;######################################################
		Case (check = "debug"):
		IniWrite, % (settings.runeshaping.debug := !settings.runeshaping.debug), % "ini" vars.poe_version "\rune-ninja.ini", settings, enable trouble-shooting
		If !settings.runeshaping.debug && WinExist("OCR debug")
			WinClose, OCR debug
		Settings_menu("runeshaping")
		;######################################################
		Case (check = "ok"):
		For outer in [1, 2]
			For key, hwnd in vars.hwnd.settings
				If InStr(key, "acInput_")
				{
					index := SubStr(key, InStr(key, "_") + 1), input := LLK_ControlGet(hwnd), output := LLK_ControlGet(vars.hwnd.settings["acOutput_" index])
					If (Blank(input) + Blank(output) = 1)
					{
						WinGetPos, xPos, yPos, width, height, % "ahk_id " vars.hwnd.settings["acOutput_" index]
						LLK_ToolTip("<- " Lang_Trans("global_errorname", 2),, xPos + width, yPos,, "FF8000")
						Return
					}
					Else If (outer = 1)
						Continue
					If Blank(input . output) && !Blank(settings.runeshaping.autocorrect[index].1 . settings.runeshaping.autocorrect[index].2)
					{
						IniDelete, % "ini" vars.poe_version "\rune-ninja.ini", autocorrect, % index
						settings.runeshaping.autocorrect.Delete(index), edited := 1
					}
					Else If (input != settings.runeshaping.autocorrect[index].1 || output != settings.runeshaping.autocorrect[index].2)
					{
						If !IsObject(settings.runeshaping.autocorrect[index])
							settings.runeshaping.autocorrect[index] := []
						IniWrite, % """" (settings.runeshaping.autocorrect[index].1 := input) "§" (settings.runeshaping.autocorrect[index].2 := output) """", % "ini" vars.poe_version "\rune-ninja.ini", autocorrect, % index
						edited := 1
					}
				}
		If edited
			Settings_menu("runeshaping")
		;######################################################
		Case RegexMatch(check, "i)ac(in|out)put_"):
		input := LLK_ControlGet(cHWND), index := SubStr(check, InStr(check, "_") + 1), type := (InStr(check, "in") ? 1 : 2)
		GuiControl, % "+c" (input != settings.runeshaping.autocorrect[index][type] ? "Red" : "Black"), % cHWND
		GuiControl, % "movedraw", % cHWND
		;######################################################
		Case (check = "league_select"):
		Settings_menu("general")
		;######################################################
		Case (check = "hold_ctrl"):
		IniWrite, % (settings.runeshaping.hold_ctrl := !settings.runeshaping.hold_ctrl), % "ini" vars.poe_version "\rune-ninja.ini", settings, hold down ctrl-key
		GuiControl, % "+c" (settings.runeshaping.hold_ctrl ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "Text", % cHWND, % Lang_Trans("global_" (settings.runeshaping.hold_ctrl ? "on" : "off"))
		GuiControl, % "movedraw", % cHWND
		;######################################################
		Case InStr(check, "pricecolor_"):
		RGB := (vars.system.click = 2 ? settings.runeshaping.colors_default[control] : RGB_Picker(settings.runeshaping["color_" control]))
		If Blank(RGB)
			Return
		IniWrite, % """" (settings.runeshaping["color_" control] := RGB) """", % "ini" vars.poe_version "\rune-ninja.ini", settings, % "color " control
		GuiControl, % "+c" RGB, % vars.hwnd.settings["pricecolor_" control "_bar"]
		;######################################################
		Case InStr(check, "font_"):
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.runeshaping.fSize := settings.general.fSize
			Else settings.runeshaping.fSize += (control = "plus") ? 1 : (settings.runeshaping.fSize > 6 ? -1 : 0)
			GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.runeshaping.fSize
			Sleep 200
		}
		IniWrite, % settings.runeshaping.fSize, % "ini" vars.poe_version "\rune-ninja.ini", settings, font-size
		LLK_FontDimensions(settings.runeshaping.fSize, fHeight, fWidth), settings.runeshaping.fWidth := fWidth, settings.runeshaping.fHeight := fHeight
		;######################################################
		Case check:
		LLK_ToolTip("no action")
	}
}

Settings_sanctum()
{
	local
	global vars, settings

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight, fWidth := settings.general.fWidth

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_sanctum2", " " Lang_Trans("global_enable") " ", "settings_sanctum enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.sanctum)

	If settings.features.sanctum && vars.help.settings["recentchanges sanctum/sekhema"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges sanctum/sekhema",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Sanctum-and-Sekhema-Planner"}

	If !settings.features.sanctum
		Return

	Gui, %GUI%: Font, underline bold
	Gui, %GUI%: Add, Text, % "xs Section y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_sanctum2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_sanctum2", settings.sanctum.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_sanctum2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "ys gSettings_sanctum2", " " Lang_Trans("m_sanctum_relicmanager") " ", "settings_sanctum relics", "hwnd.settings.relics", slop,,, cButtons, settings.sanctum.relics)
	If !vars.poe_version
		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
		, Gui_Label(GUI, "ys x+0 gSettings_sanctum2", " " Lang_Trans("m_sanctum_cheatsheet") " ", "settings_sanctum cheatsheet", "hwnd.settings.cheatsheet", [0, 1, 0, 1],,, cButtons, settings.sanctum.cheatsheet)
}

Settings_sanctum2(cHWND := "")
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.sanctum := !settings.features.sanctum), % "ini" vars.poe_version "\config.ini", features, enable sanctum planner
		Settings_menu("sanctum")
	}
	Else If (check = "cheatsheet")
	{
		IniWrite, % (settings.sanctum.cheatsheet := !settings.sanctum.cheatsheet), % "ini" vars.poe_version "\sanctum.ini", settings, enable cheat-sheet
		vars.hwnd.sanctum.uptodate := 0
		GuiControl, % "+c" (settings.sanctum.cheatsheet ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		If WinExist("ahk_id " vars.hwnd.sanctum.second)
			Sanctum()
	}
	Else If (check = "relics")
	{
		IniWrite, % (settings.sanctum.relics := !settings.sanctum.relics), % "ini" vars.poe_version "\sanctum.ini", settings, enable relic management
		If !settings.sanctum.relics && WinExist("ahk_id " vars.hwnd.sanctum_relics.main)
			Sanctum_Relics("close")
		GuiControl, % "+c" (settings.sanctum.relics ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.sanctum.fSize := settings.general.fSize
			Else settings.sanctum.fSize += (control = "plus") ? 1 : (settings.sanctum.fSize > 6 ? -1 : 0)
			GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.sanctum.fSize
			Sleep 200
		}
		IniWrite, % settings.sanctum.fSize, % "ini" vars.poe_version "\sanctum.ini", settings, font-size
		LLK_FontDimensions(settings.sanctum.fSize, fHeight, fWidth), settings.sanctum.fWidth := fWidth, settings.sanctum.fHeight := fHeight
		vars.hwnd.sanctum.uptodate := 0
		If WinExist("ahk_id " vars.hwnd.sanctum.second)
			Sanctum()
		If WinExist("ahk_id " vars.hwnd.sanctum_relics.main)
			Sanctum_Relics()
	}
	Else LLK_ToolTip("no action")

	If !settings.features.sanctum && WinExist("ahk_id " vars.hwnd.sanctum.second)
		LLK_Overlay(vars.hwnd.sanctum.main, "destroy"), LLK_Overlay(vars.hwnd.sanctum.second, "destroy"), vars.sanctum.lock := vars.sanctum.active := vars.hwnd.sanctum := vars.sanctum.scanning := ""
}

Settings_screenchecks()
{
	local
	global vars, settings

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth

	If (changes := vars.help.settings["recentchanges screen-checks"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges screen-checks",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Screen-checks"}

	For key in (active_pixel := Settings_ScreenChecksValid("pixel").1)
	{
		If !header_pixel
		{
			Gui, %GUI%: Font, % "underline bold"
			Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_screen_pixel")
			Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.help
			Gui, %GUI%: Font, % "norm"
			vars.hwnd.help_tooltips["settings_screenchecks pixel-about"] := hwnd, header_pixel := 1
		}
		Gui_Label(GUI, "Section xs gSettings_screenchecks2", " " Lang_Trans("global_info") " ", "settings_screenchecks pixel-info" handle, "hwnd.settings.info_" key, [slop, 0, slop, 0],,, cButtons)
		Gui_Label(GUI, "ys x+0 gSettings_screenchecks2" (!vars.pixelsearch[key].color1 ? " cRed" : ""), " " Lang_Trans("global_calibrate") " ", "settings_screenchecks pixel-calibration" handle, "hwnd.settings.cPixel_" key,,,, cButtons)
		Gui_Label(GUI, "ys x+0 gSettings_screenchecks2", " " Lang_Trans("global_test") " ", "settings_screenchecks pixel-test" handle, "hwnd.settings.tPixel_" key, [0, slop, 0, slop],,, cButtons), handle .= "|"
		Gui, %GUI%: Add, Text, % "ys BackgroundTrans", % Lang_Trans((key = "inventory" ? "global_" : "m_screen_") key)
	}

	If vars.client.stream && active_pixel.Count()
	{
		Gui_Label(GUI, "Section xs", " " Lang_Trans("global_variance") " ", "settings_screenchecks variance",, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" 4*fWidth,, "settings_screenchecks variance input",, [0, slop, 0, slop],,, "0x01000000")
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Center Border Number Limit3 cBlack gSettings_screenchecks2 HWNDhwnd", % vars.pixelsearch.variation
		vars.hwnd.settings.variance_pixel := hwnd, Gui_AddTooltip(hwnd, "settings_screenchecks variance input")
		Gui, %GUI%: Font, % "s" settings.general.fSize
	}

	For key in (active_image := Settings_ScreenChecksValid("image").1)
	{
		If !header_image
		{
			Gui, %GUI%: Font, bold underline
			Gui, %GUI%: Add, Text, % "xs Section BackgroundTrans y+"vars.settings.spacing, % Lang_Trans("m_screen_image")
			Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.help
			Gui, %GUI%: Font, norm
			vars.hwnd.help_tooltips["settings_screenchecks image-about"] := hwnd, handle := "", header_image := 1
		}
		Gui_Label(GUI, "Section xs gSettings_screenchecks2", " " Lang_Trans("global_info") " ", "settings_screenchecks image-info" handle, "hwnd.settings.info_" key, [slop, 0, slop, 0],,, cButtons)
		color := (!FileExist("img\Recognition (" vars.client.h "p)\GUI\" key . vars.poe_version ".bmp") ? " cRed" : "")
		Gui_Label(GUI, "ys x+0 gSettings_screenchecks2" color, " " Lang_Trans("global_calibrate") " ", "settings_screenchecks image-calibration" handle, "hwnd.settings.cImage_" key,,,, cButtons)
		Gui_Label(GUI, "ys x+0 gSettings_screenchecks2" (Blank(vars.imagesearch[key].x1) ? " cRed" : ""), " " Lang_Trans("global_test") " ", "settings_screenchecks image-test" handle, "hwnd.settings.tImage_" key, [0, slop, 0, slop],,, cButtons), handle .= "|"
		Gui, %GUI%: Add, Text, % "ys hp 0x200 BackgroundTrans", % Lang_Trans((RegExMatch(key, "i)sanctum|async|runeshaping|tradesearch") ? "m_screen_" : (key = "betrayal" ? "mechanic_" : "global_")) key, (key = "sanctum" ? vars.poe_version : ""))
	}

	If active_image.Count()
	{
		Gui_Label(GUI, "Section xs gSettings_screenchecks2", " " Lang_Trans("global_imgfolder") " ", "settings_screenchecks folder", "hwnd.settings.folder", slop,,, cButtons)
		If vars.client.stream
		{
			Gui_Label(GUI, "ys", " " Lang_Trans("global_variance") " ", "settings_screenchecks variance|",, [slop, 0, slop, 0])
			Gui_Label(GUI, "ys x+0 w" 4*fWidth " Center",, "settings_screenchecks variance input|",, [0, slop, 0, slop],,, "0x01000000")
			Gui, %GUI%: Font, % "s" settings.general.fSize - 2
			Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center Number Limit3 cBlack gSettings_screenchecks2 HWNDhwnd", % vars.imagesearch.variation
			Gui, %GUI%: Font, % "s" settings.general.fSize
			vars.hwnd.settings.variance_image := hwnd, Gui_AddTooltip(hwnd, "settings_screenchecks variance input|")
		}
	}
	Else If !(active_pixel.Count() + active_image.Count())
		Gui, %GUI%: Add, Text, % "Section xs cLime y+" vars.settings.spacing " w" settings.general.fWidth * vars.settings.min_width " BackgroundTrans", % Lang_Trans("m_screen_inactive")
}

Settings_screenchecks2(cHWND := "")
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If (check = 0)
		check := A_GuiControl

	If !InStr(check, "info_") && !RegexMatch(check, "i)cPixel_(gamescreen|close_button)")
		KeyWait, LButton

	Switch check
	{
		Case "folder":
			If FileExist("img\Recognition (" vars.client.h "p)\GUI")
				Run, % "explore img\Recognition ("vars.client.h "p)\GUI\"
			Else LLK_ToolTip(Lang_Trans("cheat_filemissing"),,,,, "red")
		Default:
			If InStr(check, "variance_")
			{
				input := LLK_ControlGet(cHWND), input := (input > 255) ? 255 : Blank(input) ? 0 : input
				IniWrite, % (vars[control "search"].variation := input), % "ini" vars.poe_version "\geforce now.ini", settings, % control "-check variation"
			}
			Else If InStr(check, "Pixel")
			{
				Switch SubStr(check, 1, 1)
				{
					Case "t":
						If Screenchecks_PixelSearch(control)
							LLK_ToolTip(Lang_Trans("global_positive"),,,,, "lime")
						Else LLK_ToolTip(Lang_Trans("global_negative"),,,,, "red")
					Case "c":
						start := A_TickCount
						While vars.poe_version && InStr("gamescreen, close_button", control) && !longpress && GetKeyState("LButton", "P")
							If (A_TickCount >= start + 250)
								longpress := 1

						If vars.poe_version && InStr("gamescreen, close_button", control)
						{
							If longpress
								result := Screenchecks_PixelRecalibrate2(control)
							Else
							{
								LLK_ToolTip(Lang_Trans("m_screen_instructions"), 2,,,, "Red")
								Return
							}
						}
						Else result := Screenchecks_PixelRecalibrate(control)
						LLK_ToolTip(Lang_Trans("global_" (result ? "success" : "fail")),,,,, (result ? "lime" : "red")), Settings_ScreenChecksValid()
						GuiControl, +cWhite, % cHWND
						GuiControl, movedraw, % cHWND
				}
			}
			Else If InStr(check, "Image")
			{
				Switch SubStr(check, 1, 1)
				{
					Case "t":
						If (Screenchecks_ImageSearch(control) > 0)
						{
							LLK_ToolTip(Lang_Trans("global_positive"),,,,, "lime"), Settings_ScreenChecksValid()
							GuiControl, +cWhite, % cHWND
							GuiControl, movedraw, % cHWND
						}
						Else LLK_ToolTip(Lang_Trans("global_negative"),,,,, "red")
					Case "c":
						pClipboard := Screenchecks_ImageRecalibrate("", control)
						If (pClipboard <= 0)
							Return
						Else
						{
							If vars.pics.screen_checks[control]
								DeleteObject(vars.pics.screen_checks[control])
							vars.pics.screen_checks[control] := Gdip_CreateHBITMAPFromBitmap(pClipboard, 0)
							Gdip_SaveBitmapToFile(pClipboard, "img\Recognition (" vars.client.h "p)\GUI\" control . vars.poe_version ".bmp", 100), Gdip_DisposeImage(pClipboard)
							For key in vars.imagesearch[control]
							{
								If (SubStr(key, 1, 1) = "x" || SubStr(key, 1, 1) = "y") && IsNumber(SubStr(key, 2, 1))
									vars.imagesearch[control][key] := ""
							}
							IniWrite, % "", % "ini" vars.poe_version "\screen checks ("vars.client.h "p).ini", % control, last coordinates
							Settings_ScreenChecksValid()
							GuiControl, +cWhite, % vars.hwnd.settings["cImage_"control]
							GuiControl, movedraw, % vars.hwnd.settings["cImage_"control]
							GuiControl, +cRed, % vars.hwnd.settings["tImage_"control]
							GuiControl, movedraw, % vars.hwnd.settings["tImage_"control]
						}
				}
			}
			Else If InStr(check, "info_")
				Screenchecks_Info(control)
			Else LLK_ToolTip("no action")
	}
}

Settings_ScreenChecksValid(type := "")
{
	local
	global vars, settings

	valid := 1, active_pixel := {}, active_image := {}
	For key, val in vars.pixelsearch.list
		If (key = "inventory") && !(settings.features.iteminfo * settings.iteminfo.trigger)
		|| (key = "gamescreen" || key = "close_button")
		;If (key = "gamescreen") && !vars.cloneframes.gamescreen
		;|| (key = "close_button") && !(vars.cloneframes.enabled && settings.cloneframes.closebutton_toggle)
		;|| (key = "inventory") && !(vars.cloneframes.inventory || settings.features.iteminfo * (settings.iteminfo.compare + settings.iteminfo.trigger) || settings.features.exchange || settings.features.sanctum * settings.sanctum.relics || settings.features.mapinfo * settings.mapinfo.trigger)
			Continue
		Else valid *= vars.pixelsearch[key].color1 ? 1 : 0, active_pixel[key] := 1

	If (type = "pixel")
		Return [active_pixel, valid]

	For key, val in vars.imagesearch.list
		If (key = "skilltree" && (vars.poe_version || !settings.features.leveltracker)) || (key = "stash" && !(settings.features.maptracker * settings.maptracker.loot))
		|| (key = "atlas") && !settings.features.statlas || RegexMatch(key, "i)betrayal|exchange|sanctum") && !settings.features[key] || InStr(key, "async") && !settings.features.async
		|| InStr(key, "runeshaping") && (!settings.features.runeshaping || InStr(key, "2") && (settings.general.input_method = 1) || !InStr(key, "2") && (settings.general.input_method = 2))
		|| (key = "tradesearch") && !settings.qol.quickpob
			Continue
		Else valid *= !Blank(vars.imagesearch[key].x1) && FileExist("img\Recognition (" vars.client.h "p)\GUI\" key . vars.poe_version ".bmp") ? 1 : 0, active_image[key] := 1

	If (type = "image")
		Return [active_image, valid]

	GuiControl, % (vars.linux ? (!valid ? "-" : "+") : (!valid ? "+" : "-")) "Hidden", % vars.hwnd.settings["background_screen-checks"]
}

Settings_searchstrings()
{
	local
	global vars, settings
	static fSize, wList, listcount, wHotkey

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, cDisabled := settings.general.cDisabled, fHeight := settings.general.fHeight
	If (fSize != settings.general.fSize || listcount != vars.searchstrings.list.Count())
	{
		fSize := settings.general.fSize, dimensions := [], listcount := vars.searchstrings.list.Count()
		For string, val in vars.searchstrings.list
			If !InStr(string, "_")
				dimensions.Push(Lang_Trans("m_search_" string) ? Lang_Trans("m_search_" string) : string)
		LLK_PanelDimensions(dimensions, fSize, wList, hList)
		LLK_PanelDimensions([Lang_Trans("global_hotkey",,, 1) " ", Lang_Trans("global_save") " "], fSize, wHotkey, hHotkey,,, 0)
	}

	If (changes := vars.help.settings["recentchanges search-strings"].Count())
		Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges search-strings",, 1)

	Gui_Label(GUI, (changes ? "ys" : "Section x" x_anchor " y" vars.settings.ySelection), " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",,,,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Search-strings"}
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " poe.re ", "settings_searchstrings poe-regex",,,,, cButtons), vars.URLs[hwnd.text] := "https://poe" StrReplace(vars.poe_version, " ") ".re"
	hwnd_last := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd_last.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"

	For string, val in vars.searchstrings.list
	{
		If InStr(string, "_")
			Continue
		If (A_Index = 1)
		{
			Gui, %GUI%: Font, bold underline
			Gui, %GUI%: Add, Text, % "xs Section BackgroundTrans y+"vars.settings.spacing, % Lang_Trans("m_search_usecases")
			Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd69", % "HBitmap:*" vars.pics.global.help
			Gui, %GUI%: Font, norm
			vars.hwnd.help_tooltips["settings_searchstrings about"] := hwnd69
		}
		var := vars.searchstrings.list[string], tooltip := "settings_searchstrings enable" (string = "hideout lilly" ? "-lilly" : (string = "beast crafting" ? "-beastcrafting" : "")) handle
		Gui_Label(GUI, "Section xs w" wList " gSettings_searchstrings2", " " (Lang_Trans("m_search_" string) ? Lang_Trans("m_search_" string) : string), tooltip, "hwnd.settings.enable_" string, [slop, 0, slop,0],,, cButtons, var.enable)

		color := (!var.enable ? cDisabled : (!FileExist("img\Recognition (" vars.client.h "p)\GUI\[search-strings" vars.poe_version "] " string ".bmp") ? "Red" : "White"))
		Gui_Label(GUI, "ys x+0" (var.enable ? " gSettings_searchstrings2" : "") " c" color, " " Lang_Trans("global_calibrate") " ", "settings_searchstrings calibrate" handle, "hwnd.settings.cal_" string,,,, cButtons)

		color := !var.enable ? cDisabled : !var.x1 ? "Red" : "White"
		Gui_Label(GUI, "ys x+0" (var.enable ? " gSettings_searchstrings2" : "") " c" color, " " Lang_Trans("global_test") " ", "settings_searchstrings test" handle, "hwnd.settings.test_" string,,,, cButtons)

		Gui_Label(GUI, "ys x+0 gSettings_searchstrings2", " " Lang_Trans("global_edit") " ", "settings_searchstrings edit" handle, "hwnd.settings.edit_" string,,,, cButtons)

		Gui_Label(GUI, "ys x+0 w" fHeight " Center" (string = "beast crafting" ? " c" cDisabled : " gSettings_searchstrings2"), "x", "settings_searchstrings delete" handle, "hwnd.settings.del_" string,,,, cButtons)

		hwnd_last := Gui_Label(GUI, "ys x+0 gSettings_searchstrings2", " " Lang_Trans("global_copy") " ", "settings_searchstrings copy" handle, "hwnd.settings.copy_" string, [0, slop, 0, slop],,, cButtons), handle .= "|"
	}

	hwnd_add := Gui_Label(GUI, "Section xs y+" vars.settings.spacing, " " Lang_Trans("m_search_add",,, 1) " ", "settings_searchstrings about",, [slop, 0, slop, 0])
	Gui, %GUI%: Add, Button, % "xp yp wp hp Hidden default HWNDhwnd gSettings_searchstrings2", ok
	vars.hwnd.settings.add := hwnd, width := (xMax := LLK_ControlGetPos(hwnd_last.text).xMax) - LLK_ControlGetPos(hwnd_add.text).xMax

	Gui_Label(GUI, "ys x+0 w" width,, "settings_searchstrings add",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd"
	vars.hwnd.settings.name := hwnd, Gui_AddTooltip(hwnd, "settings_searchstrings add")
	Gui, %GUI%: Font, % "s" settings.general.fSize
	GuiControl, % "+c" (!vars.searchstrings.enabled ? cDisabled : "White"), % vars.hwnd.settings["search-strings"]
	GuiControl, % "movedraw", % vars.hwnd.settings["search-strings"]

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_search_universal")
	Gui, %GUI%: Add, Pic, % "ys hp w-1 BackgroundTrans HWNDhwnd_pic", % "HBitmap:*" vars.pics.global.help
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs gSettings_searchstrings2", " " Lang_Trans("m_search_edit") " ", "settings_searchstrings edit" handle, "hwnd.settings.edit_universal_search-strings", slop,,, cButtons)

	Gui_Label(GUI, "Hidden ys w" wHotkey " Center cRed gSettings_searchstrings2", Lang_Trans("global_save"),, ["hwnd.settings.universal_save", "_bar"], [slop, 0, slop, 0],, "push FF0000", cButtons)
	hwnd := Gui_Label(GUI, "xp yp w" wHotkey " Center", Lang_Trans("global_hotkey",,, 1),, ["hwnd.settings.universal_label", "_bar"], [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" xMax - LLK_ControlGetPos(hwnd.text).xMax,, "settings_hotkeys formatting",, [0, slop, 0, slop],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 4
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd2 gSettings_searchstrings2", % settings.searchstrings.universal_hotkey
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.help_tooltips["settings_searchstrings universal"] := hwnd_pic, vars.hwnd.settings.universal_bind := hwnd2, Gui_AddTooltip(hwnd2, "settings_hotkeys formatting")
}

Settings_searchstrings2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "del_")
		KeyWait, LButton

	If InStr(check, "cal_")
	{
		pBitmap := Screenchecks_ImageRecalibrate()
		If (pBitmap > 0)
		{
			If vars.pics.search_strings[control]
				DeleteObject(vars.pics.search_strings[control])
			vars.pics.search_strings[control] := Gdip_CreateHBITMAPFromBitmap(pBitmap, 0)
			Gdip_SaveBitmapToFile(pBitmap, "img\Recognition (" vars.client.h "p)\GUI\[search-strings" vars.poe_version "] " control ".bmp", 100)
			Gdip_DisposeImage(pBitmap)
			IniDelete, % "ini" vars.poe_version "\search-strings.ini", % control, last coordinates
			Settings_menu("search-strings")
		}
	}
	Else If InStr(check, "test_")
	{
		If String_Search(control)
		{
			GuiControl, +cWhite, % vars.hwnd.settings["test_"control]
			GuiControl, movedraw, % vars.hwnd.settings["test_"control]
			Init_searchstrings()
		}
	}
	Else If InStr(check, "edit_")
		String_Menu(control)
	Else If InStr(check, "del_")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings["delbar_"control], "LButton",,, 500, "Red", vars.settings.cButtons)
		{
			IniDelete, % "ini" vars.poe_version "\search-strings.ini", searches, % control
			IniDelete, % "ini" vars.poe_version "\search-strings.ini", % control
			FileDelete, % "img\Recognition (" vars.client.h "p)\GUI\[search-strings" vars.poe_version "] " control ".bmp"
			Settings_menu("search-strings")
		}
		Else Return
	}
	Else If InStr(check, "enable_")
	{
		IniWrite, % (vars.searchstrings.list[control].enable := !vars.searchstrings.list[control].enable), % "ini" vars.poe_version "\search-strings.ini", searches, % control
		Settings_menu("search-strings")
	}
	Else If (check = "add") || InStr(check, "copy_")
	{
		name := Trim(LLK_ControlGet(vars.hwnd.settings.name), " ")
		WinGetPos, x, y, w, h, % "ahk_id "vars.hwnd.settings.name
		If (name = "searches")
			error := ["invalid name", 1]
		If vars.searchstrings.list.HasKey(name)
			error := ["name already in use", 1.5]
		Loop, Parse, name
			If !LLK_IsType(A_LoopField, "alnum")
				error := ["regular letters, spaces,`nand numbers only", 2]
		If (name = "")
			error := ["name cannot be blank", 1.5]
		If error.1
		{
			LLK_ToolTip(error.1, error.2, x, y + h,, "red")
			Return
		}

		If InStr(check, "copy_")
		{
			read := LLK_IniRead("ini" vars.poe_version "\search-strings.ini", control)
			write := "last coordinates="
			Loop, parse, read, `n, % " `r"
				If !InStr(A_LoopField, "last coordinates")
					write .= "`n" A_LoopField
			IniWrite, % write, % "ini" vars.poe_version "\search-strings.ini", % name
		}
		Else IniWrite, % "", % "ini" vars.poe_version "\search-strings.ini", % name, last coordinates

		IniWrite, 1, % "ini" vars.poe_version "\search-strings.ini", searches, % name
		Settings_menu("search-strings")
	}
	Else If (check = "universal_bind")
	{
		input := LLK_ControlGet(cHWND)
		GuiControl, % (input != settings.searchstrings.universal_hotkey ? "-" : "+") "Hidden", % vars.hwnd.settings.universal_save
		GuiControl, % (input != settings.searchstrings.universal_hotkey ? "-" : "+") "Hidden", % vars.hwnd.settings.universal_save_bar
		If vars.linux
		{
			GuiControl, % (input != settings.searchstrings.universal_hotkey ? "+" : "-") "Hidden", % vars.hwnd.settings.universal_label
			GuiControl, % (input != settings.searchstrings.universal_hotkey ? "+" : "-") "Hidden", % vars.hwnd.settings.universal_label_bar
		}
	}
	Else If (check = "universal_save")
	{
		input := Trim(LLK_ControlGet(vars.hwnd.settings.universal_bind), " ")
		If !Blank(input) && !Hotkeys_Convert(input)
		{
			LLK_ToolTip(Lang_Trans("m_hotkeys_error"),,,,, "Red")
			Return
		}
		Hotkey, IfWinActive, ahk_group poe_ahk_window
		If !Blank(settings.searchstrings.universal_hotkey)
			Hotkey, % Hotkeys_Convert(settings.searchstrings.universal_hotkey), String_Universal, Off
		If !Blank(input)
			Hotkey, % Hotkeys_Convert(settings.searchstrings.universal_hotkey := input), String_Universal, On
		IniWrite, % """" input """", % "ini" vars.poe_version "\search-strings.ini", universal_search-strings, hotkey_
		GuiControl, +Hidden, % vars.hwnd.settings.universal_save
		GuiControl, +Hidden, % vars.hwnd.settings.universal_save_bar
		If vars.linux
		{
			GuiControl, % "-Hidden", % vars.hwnd.settings.universal_label
			GuiControl, % "-Hidden", % vars.hwnd.settings.universal_label_bar
		}
	}
	Else LLK_ToolTip("no action")
}

Settings_stash()
{
	local
	global vars, settings
	static fSize, wActiveTab

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fWidth := settings.general.fWidth, fHeight := settings.general.fHeight

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_stash2", " " Lang_Trans("global_enable") " ", "settings_stash enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.stash)

	If settings.features.stash && vars.help.settings["recentchanges stash-ninja"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges stash-ninja",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Stash‐Ninja"}

	If !settings.features.stash
		Return

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_stash_active",,, 1), Lang_Trans("m_stash_infolder")], fSize, wActiveTab, h)
	}

	Gui, %GUI%: Font, underline bold
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " 0x200 BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Add, Button, % "xp yp wp hp Hidden Default HWNDhwnd gSettings_stash2", OK
	Gui, %GUI%: Font, norm
	vars.hwnd.settings.apply_button := hwnd, league := Lang_Trans("global_league_" settings.general.league.1) " " Lang_Trans("global_league_" settings.general.league[vars.poe_version ? 3 : 4])
	
	If vars.client.stream || (settings.general.lang_client = "unknown")
	{
		Gui_Label(GUI, "ys", " " Lang_Trans("global_hotkey") " ",,, [slop, 0, slop, 0])
		Gui_Label(GUI, "ys x+0 w" 6*fWidth,, "settings_stash hotkey",, [0, slop, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 4
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd cBlack Border gSettings_stash2", % settings.stash.hotkey
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings.hotkey := hwnd, Gui_AddTooltip(hwnd, "settings_stash hotkey")
	}

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_league") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 gSettings_stash2 cLime", " " league " ", "settings_league selection other", "hwnd.settings.league_select", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_stash2", " " Lang_Trans("m_stash_globalprofiles") " ", "settings_stash global profiles", "hwnd.settings.use_global",,,, cButtons, settings.stash.use_global)
	Gui_Label(GUI, "ys x+0 gSettings_stash2", " " Lang_Trans("m_stash_pricehistory") " ", "settings_stash history", "hwnd.settings.history", [0, 1, 0, 1],,, cButtons, settings.stash.history)
	If settings.stash.use_global
		Settings_stash_profiles(GUI, "global")

	Gui, %GUI%: Font, % "bold underline cWhite s" settings.general.fSize
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys", " " Lang_Trans("global_font",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_stash2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_stash2", settings.stash.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_stash2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	For key, val in settings.stash
		If IsObject(val) && val.bookmarking
		{
			bookmarks_enabled := 1
			Break
		}

	Gui_Label(GUI, "Section xs", " " Lang_Trans("stash_pricetags",,, 1) " ",,, [slop, 0, slop, 0])
	colors := settings.stash.colors.Clone()

	Loop 3
	{
		If (A_Index = 2) || (A_Index = 3) && !bookmarks_enabled
			Continue
		color1 := colors[A_Index * 2 - 1], color2 := colors[A_Index * 2]
		Gui_Label(GUI, "Section ys x+0 c" color1, " 69.42 ", "settings_stash color tag" A_Index,,,, "push 000000", color2)
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_stash2",, "settings_generic color double" handle, "hwnd.settings.color_" 2*A_Index - 1,,, "push 000000", color1)
		Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_stash2",, "settings_generic color double1" handle, "hwnd.settings.color_" 2*A_Index, [0, (slop && (!bookmarks_enabled || A_Index = 3)), 0, (slop && (!bookmarks_enabled || A_Index = 3))],, "push 000000", color2)
		handle .= "|"
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs x" x_anchor " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_stash_tabs")
	Gui, %GUI%: Font, norm

	If WinExist("ahk_id " vars.hwnd.stash.main) && vars.stash.active
		tab := vars.settings.selected_tab := vars.stash.active
	Else tab := 0

	tab_name := (tab ? Lang_Trans("m_stash_" tab) : Lang_Trans("global_none"))
	Gui_Label(GUI, "Section xs w" wActiveTab " Center", Lang_Trans("m_stash_active",,, 1), "settings_stash config",, [slop, 0, (slop && !tab), 0])

	If tab
		LLK_PanelDimensions([tab_name, Lang_Trans("m_stash_bookmarking")], fSize, width, h)
	Gui_Label(GUI, "ys x+0" (tab ? " w" width : "") " Center", " " tab_name " ", "settings_stash config|",, [0, slop, 0, (slop && !tab)],,, 0, [tab, "FFFF00"])

	If !tab
		Return

	Gui_Label(GUI, "ys", " " Lang_Trans("m_stash_grid",,, 1) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_stash2", "–", "settings_stash gap", "hwnd.settings.gap-_" tab,,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_stash2", settings.stash[tab].gap, "settings_stash gap|", "hwnd.settings.gap0_" tab,,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_stash2", "+", "settings_stash gap||", "hwnd.settings.gap+_" tab, [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "Section xs y+0 w" wActiveTab " Center gSettings_stash2", Lang_Trans("m_stash_infolder"), "settings_stash in folder", "hwnd.settings.infolder_" tab, [0, 0, slop, 0],,, cButtons, settings.stash[tab].in_folder)
	Gui_Label(GUI, "ys x+0 w" width " Center gSettings_stash2", Lang_Trans("m_stash_bookmarking"), "settings_stash bookmarking", "hwnd.settings.bookmarking_" tab, [0, 0, 0, slop],,, cButtons, settings.stash[tab].bookmarking)

	If !settings.stash.use_global
		Settings_stash_profiles(GUI, tab)
}

Settings_stash2(cHWND)
{
	local
	global vars, settings
	static in_progress

	If in_progress
		Return
	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1), in_progress := 1
	If !InStr(check, "test") && !InStr(check, "font_")
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.stash := !settings.features.stash), % "ini" vars.poe_version "\config.ini", features, enable stash-ninja
		If !settings.features.stash
			Stash_Close()
		Settings_menu("stash-ninja")
	}
	Else If (check = "league_select")
		Settings_menu("general")
	Else If (check = "hotkey")
	{
		GuiControl, +cRed, % cHWND
		GuiControl, movedraw, % cHWND
	}
	Else If (check = "apply_button")
	{
		ControlGetFocus, hwnd, % "ahk_id " vars.hwnd.settings.main
		ControlGet, hwnd, HWND,, % hwnd
		If !InStr(vars.hwnd.settings.hotkey, hwnd)
		{
			in_progress := 0
			Return
		}
		If (hwnd = vars.hwnd.settings.min_trade)
		{
			input := LLK_ControlGet(vars.hwnd.settings.min_trade)
			IniWrite, % (settings.stash.min_trade := !input ? "" : input), % "ini" vars.poe_version "\stash-ninja.ini", settings, minimum trade value
			Init_stash("bulk_trade"), Settings_menu("stash-ninja"), in_progress := 0
			Return
		}
		Else If (hwnd = vars.hwnd.settings.hotkey)
		{
			If (StrLen(input0 := LLK_ControlGet(vars.hwnd.settings.hotkey)) > 1)
				Loop, Parse, % "^!#+"
					input := (A_Index = 1) ? input0 : input, input := StrReplace(input, A_LoopField)
			If !Hotkeys_VK(input)
			{
				WinGetPos, x, y, w, h, % "ahk_id " vars.hwnd.settings.hotkey
				LLK_ToolTip(Lang_Trans("m_hotkeys_error"), 1.5, x + w - 1, y,, "Red")
			}
			Else
			{
				Hotkey, IfWinActive, ahk_group poe_window
				Hotkey, % "~" Hotkeys_Convert(settings.stash.hotkey), Stash_Selection, Off
				Hotkey, % "~" Hotkeys_Convert(settings.stash.hotkey := input0), Stash_Selection, On
				IniWrite, % """" input0 """", % "ini" vars.poe_version "\stash-ninja.ini", settings, hotkey
				GuiControl, +cBlack, % vars.hwnd.settings.hotkey
				GuiControl, movedraw, % vars.hwnd.settings.hotkey
			}
			in_progress := 0
			Return
		}
	}
	Else If InStr(check, "enable_")
	{
		IniWrite, % (settings.stash[control].enable := LLK_ControlGet(cHWND)), % "ini" vars.poe_version "\stash-ninja.ini", % control, enable
		If !settings.stash[control].enable && WinExist("ahk_id " vars.hwnd.stash.main)
			Stash_Close()
		Settings_menu("stash-ninja")
	}
	Else If (check = "history")
	{
		IniWrite, % (settings.stash.history := !settings.stash.history), % "ini" vars.poe_version "\stash-ninja.ini", settings, enable price history
		GuiControl, % "+c" (settings.stash.history ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If (check = "use_global")
	{
		IniWrite, % (settings.stash.use_global := !settings.stash.use_global), % "ini" vars.poe_version "\stash-ninja.ini", settings, use global profiles
		Settings_menu()
		If WinExist("ahk_id " vars.hwnd.stash.main)
			Stash(vars.stash.active)
	}
	Else If (check = "exalt")
		IniWrite, % (settings.stash.show_exalt := LLK_ControlGet(cHWND)), % "ini" vars.poe_version "\stash-ninja.ini", settings, show exalt conversion
	Else If (check = "min_trade")
	{
		GuiControl, +cRed, % cHWND
		GuiControl, movedraw, % cHWND
	}
	Else If (check = "autoprofiles")
	{
		IniWrite, % (settings.stash.autoprofiles := LLK_ControlGet(cHWND)), % "ini" vars.poe_version "\stash-ninja.ini", settings, enable trade-value profiles
		Init_stash("bulk_trade"), Settings_menu("stash-ninja")
	}
	Else If InStr(check, "font_")
	{
		If (control = "minus") && (settings.stash.fSize <= 6)
		{
			in_progress := 0
			Return
		}
		While GetKeyState("LButton", "P") ;&& !InStr(check, "reset")
		{
			If (control = "reset")
				settings.stash.fSize := settings.general.fSize
			Else settings.stash.fSize += (control = "minus" && settings.stash.fSize > 6) ? -1 : (control = "plus" ? 1 : 0)
			GuiControl, Text, % vars.hwnd.settings.font_reset, % settings.stash.fSize
			Sleep 150
		}
		IniWrite, % settings.stash.fSize, % "ini" vars.poe_version "\stash-ninja.ini", settings, font-size
		Init_stash("font")
	}
	Else If InStr(check, "color_")
	{
		color := (vars.system.click = 1) ? RGB_Picker(settings.stash.colors[control]) : (InStr("135", control) ? "000000" : (control = 2) ? "00CC00" : (control = 4) ? "FF8000" : "00CCCC")
		If Blank(color)
		{
			in_progress := 0
			Return
		}
		IniWrite, % (settings.stash.colors[control] := color), % "ini" vars.poe_version "\stash-ninja.ini", UI, % (InStr("135", control) ? "text" : "background") " color" (control > 2 ? Ceil(control/2) : "")
		Settings_menu("stash-ninja")
	}
	Else If InStr(check, "gap")
	{
		If InStr(check, "-") && (settings.stash[control].gap = 0)
		{
			in_progress := 0
			Return
		}
		If InStr(check, "0")
			settings.stash[control].gap := vars.stash.tabs[control].2
		Else settings.stash[control].gap += InStr(check, "-") ? -1 : 1
		IniWrite, % settings.stash[control].gap, % "ini" vars.poe_version "\stash-ninja.ini", % control, gap
		GuiControl, Text, % vars.hwnd.settings["gap0_" control], % settings.stash[control].gap
		Init_stash("gap")
	}
	Else If InStr(check, "infolder_")
	{
		groups := (vars.poe_version ? [["currency1"], ["delirium"], ["essences"], ["ritual"], ["runes1", "runes2", "soulcores", "idols"], ["fragments"], ["abyss"], ["expedition"], ["breach"]]
			: [["fragments", "threads"], ["currency1", "currency2", "currency3"], ["delve"], ["blight"], ["delirium"], ["essences"], ["ultimatum"]])
		gCheck := LLK_HasVal(groups, control,,,, 1)

		prev := settings.stash[control].in_folder
		For index, tab in groups[gCheck]
			IniWrite, % (settings.stash[tab].in_folder := !prev), % "ini" vars.poe_version "\stash-ninja.ini", % tab, tab is in folder
		GuiControl, % "+c" (settings.stash[control].in_folder ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
		Init_stash(1)
	}
	Else If InStr(check, "bookmarking")
	{
		IniWrite, % (settings.stash[vars.stash.active].bookmarking := !settings.stash[vars.stash.active].bookmarking), % "ini" vars.poe_version "\stash-ninja.ini", % vars.stash.active, bookmarking
		Settings_menu()
	}
	Else If InStr(check, "limits")
	{
		types := {"bot": 1, "top": 2, "cur": 3}
		input := StrReplace(LLK_ControlGet(cHWND), ",", "."), lIndex := SubStr(check, 7, 1), lType := types[SubStr(check, 8, 3)], tab := control, currencies := ["c", "e", "d", "%"]
		If (SubStr(input, 1, 1) = "." || SubStr(input, 0) = ".") || InStr(input, "+")
			input := "invalid"
		array := (tab = "global" ? settings.stash.global_profile : settings.stash[tab].limits)
		If Blank(input)
			settings.stash[tab].limits0[lIndex][lType] := array[lIndex][lType] := "", input := "null"
		Else
		{
			lTop := array[lIndex].2, lBot := array[lIndex].1
			If (lType < 3) && !IsNumber(input) || (lType = 1 && !Blank(lTop) && input > lTop) || (lType = 2 && !Blank(lBot) && input < lBot)
			|| (lType = 3) && !InStr("c" (vars.poe_version ? "e" : "") "d%", input)
				valid := 0
			Else valid := 1
			GuiControl, % "+c" (!valid ? "Red" : "Black"), % cHWND
			GuiControl, movedraw, % cHWND
			If !valid
			{
				in_progress := 0
				Return
			}
			If (lType = 3)
				input := InStr("ced%", input)
			settings.stash[tab].limits0[lIndex][lType] := array[lIndex][lType] := input
			While InStr(array[lIndex][lType], ".") && InStr(".0", SubStr(array[lIndex][lType], 0))
				input := settings.stash[tab].limits0[lIndex][lType] := array[lIndex][lType] := SubStr(array[lIndex][lType], 1, -1)
		}
		IniWrite, % input, % "ini" vars.poe_version "\stash-ninja.ini", % (tab = "global" ? "global profiles" : tab), % "limit " lIndex " " SubStr(check, 8, 3)
	}
	Else If InStr(check, "test")
		Stash(vars.settings.selected_stash, 1)
	Else LLK_ToolTip("no action")

	For index, val in ["limits", "gap", "color_", "font_", "history", "folder", "bookmarking_"]
		If InStr(check, val) && WinExist("ahk_id " vars.hwnd.stash.main)
			Stash("refresh", (val = "gap") ? 1 : 0)
	in_progress := 0
}

Settings_stash_profiles(GUI_name, tab)
{
	local
	global vars, settings

	fHeight := settings.general.fHeight, cButtons := settings.general.cButtons, slop := settings.general.slop, fWidth := settings.general.fWidth
	currencies := ["c", "e", "d", "%"]
	Gui_Label(GUI_name, "Section xs y+" vars.settings.spacing " w" 5*fHeight + 20*fWidth " Center", " " Lang_Trans("m_stash_limits",,, 1) " ", "settings_stash limits",, [slop, slop, 0, 0])
	Gui, %GUI_name%: Font, % "s" settings.general.fSize - 2 " cBlack"

	Loop 5
	{
		Gui_Label(GUI_name, "Section " (A_Index = 1 ? "xs y+0" : "ys x+0") " w" fHeight " h" fHeight - 2 " Center 0x200 cWhite", A_Index, "settings_stash profiles" handle,,,,, 0)

		array := (tab = "global" ? settings.stash.global_profile[A_Index] : settings.stash[tab].limits[A_Index])
		Gui_Label(GUI_name, "xs y+0 w" fHeight " h" fHeight - 2,, "settings_stash currencies" handle,, [0, 0, (slop && A_Index = 1), 0],,, "0x50" cButtons)
		Gui, %GUI_name%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd2 gSettings_stash2 Limit1", % currencies[array.3]

		Gui_Label(GUI_name, "Section ys x+0 w" 4*fWidth " h" fHeight - 2,, "settings_stash top" handle,,,,, "0x50" cButtons)
		Gui, %GUI_name%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd gSettings_stash2 Limit" style, % array.2

		Gui_Label(GUI_name, "xs y+0 w" 4*fWidth " h" fHeight - 2,, "settings_stash bot" handle,, [0, 0, 0, (slop && A_Index = 5)],,, "0x50" cButtons)
		Gui, %GUI_name%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd1 Limit gSettings_stash2 wp hp" style, % array.1
		Gui_AddTooltip(hwnd2, "settings_stash currencies" handle), Gui_AddTooltip(hwnd, "settings_stash top" handle), Gui_AddTooltip(hwnd1, "settings_stash bot" handle)
		vars.hwnd.settings["limits" A_Index "top_" tab] := hwnd, vars.hwnd.settings["limits" A_Index "bot_" tab] := hwnd1, vars.hwnd.settings["limits" A_Index "cur_" tab] := hwnd2, handle .= "|"
	}
}

Settings_statlas()
{
	local
	global vars, settings

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, slop := settings.general.slop, cButtons := settings.general.cButtons, fHeight := settings.general.fHeight, fWidth := settings.general.fWidth

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection " gSettings_statlas2", " " Lang_Trans("global_enable") " ", "settings_statlas enable", "hwnd.settings.enable", slop,,, cButtons, settings.features.statlas)

	If settings.features.statlas && vars.help.settings["recentchanges statlas"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges statlas",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, 1, 0, 1],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/Statlas"}

	If !settings.features.statlas
		Return

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs Center y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_statlas2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_statlas2", settings.statlas.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_statlas2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)
	
	Gui_Label(GUI, "ys gSettings_statlas2", " " Lang_Trans("ms_mapping tracker") " ", "settings_statlas maptracker", "hwnd.settings.maptracker", slop,,, cButtons, settings.statlas.maptracker)

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_statlas2", " " Lang_Trans("global_troubleshoot") " ", "settings_statlas troubleshoot", "hwnd.settings.debug", [0, 1, 0, 1],,, cButtons, settings.statlas.debug)
}

Settings_statlas2(cHWND)
{
	local
	global vars, settings

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
		KeyWait, LButton

	If (check = "enable")
	{
		IniWrite, % (settings.features.statlas := !settings.features.statlas), % "ini" vars.poe_version "\config.ini", features, enable statlas
		Settings_menu("statlas")
	}
	Else If (check = "maptracker")
	{
		IniWrite, % (settings.statlas.maptracker := !settings.statlas.maptracker), % "ini" vars.poe_version "\statlas.ini", settings, include map-tracker data
		GuiControl, % "+c" (settings.statlas.maptracker ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else If InStr(check, "font_")
	{
		While GetKeyState("LButton", "P")
		{
			If (control = "reset")
				settings.statlas.fSize := settings.general.fSize
			Else settings.statlas.fSize += (control = "minus") ? -1 : 1, settings.statlas.fSize := (settings.statlas.fSize < 6) ? 6 : settings.statlas.fSize
			GuiControl, text, % vars.hwnd.settings.font_reset, % settings.statlas.fSize
			Sleep 150
		}
		IniWrite, % settings.statlas.fSize, % "ini" vars.poe_version "\statlas.ini", settings, font-size
		LLK_FontDimensions(settings.statlas.fSize, height, width), settings.statlas.fWidth := width, settings.statlas.fHeight := height
	}
	Else If (check = "debug")
	{
		IniWrite, % (settings.statlas.debug := !settings.statlas.debug), % "ini" vars.poe_version "\statlas.ini", settings, enable trouble-shooting
		GuiControl, % "+c" (settings.statlas.debug ? "Lime" : settings.general.cDisabled), % cHWND
		GuiControl, % "movedraw", % cHWND
	}
	Else LLK_ToolTip("no action")
}

Settings_TLDR()
{
	local
	global vars, settings
	static fSize, wHotkey, wShared, wExclusive, wStyle

	GUI := "settings_menu" vars.settings.GUI_toggle, x_anchor := vars.settings.x_anchor, margin := vars.settings.line1, shared := settings.TLDR.hotkey_shared, slop := settings.general.slop, cButtons := settings.general.cButtons
	fHeight := settings.general.fHeight, radius := settings.general.radius, fWidth := settings.general.fWidth, enabled := settings.features.TLDR

	Gui_Label(GUI, "Section x" x_anchor " y" vars.settings.ySelection . (vars.client.h <= 720 ? "" : " gSettings_TLDR2"), " " Lang_Trans("global_enable") " ", "settings_TLDR enable", "hwnd.settings.enable", slop,,, cButtons, enabled)

	If settings.features.TLDR && vars.help.settings["recentchanges tldr-tooltips"].Count()
		Gui_Label(GUI, "ys cFFFF00", " " Lang_Trans("global_changes") " ", "settings_recentchanges tldr-tooltips",, 1)

	Gui_Label(GUI, "ys", " " Lang_Trans("global_web") " ",,, [1, 0, 1, 0])
	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " wiki ", "settings_website",, [0, !enabled, 0, !enabled],,, cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/wiki/TLDR‐Tooltips"}

	If (vars.client.h <= 720)
	{
		Gui, %GUI%: Add, Text, % "xs Section cRed w" settings.general.fWidth * vars.settings.min_width " y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_ocr_unsupported")
		Return
	}
	If !enabled
		Return

	hwnd := Gui_Label(GUI, "ys x+0 gURL cAqua", " ahk: keys ", "settings_website|",, [0, 1, 0, 1],,, cButtons), vars.URLs[hwnd.text] := "https://www.autohotkey.com/docs/v1/KeyList.htm"
	If (settings.general.lang_client != "english") && !vars.client.stream
	{
		Settings_unsupported()
		Return
	}

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("ms_hotkeys"), Lang_Trans("global_save")], fSize, wHotkey, hHotkey), wHotkey -= 2
		LLK_PanelDimensions([Lang_Trans("global_shared"), Lang_Trans("global_separate")], fSize, wShared, hShared), wShared := Max(wShared - 2, 8*settings.general.fWidth)
		LLK_PanelDimensions([Lang_Trans("m_hotkeys_exclusive")], fSize, wExclusive, hExclusive), wExclusive -= 2
		LLK_PanelDimensions([Lang_Trans("global_style") " 7", Lang_Trans("global_regular")], fSize, wStyle, hStyle), wStyle -= 2
	}
	If !settings.TLDR.hotkey_shared && !Blank(settings.TLDR.hotkey)
		wHotkey1 := Max(wHotkey, wExclusive)
	Else wHotkey1 := wHotkey

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "xs Section y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_general")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Hidden Section xs w" wHotkey1 . (shared || Blank(settings.TLDR.hotkey) ? " h" 2*fHeight - 2 " 0x200" : "") " Center cRed gSettings_TLDR2", Lang_Trans("global_save"),, ["hwnd.settings.hotkey_save", "_bar"], [slop, 0, (slop && (shared || Blank(settings.TLDR.hotkey))), 0], radius, "push FF0000", cButtons)
	Gui_Label(GUI, "xp yp w" wHotkey1 . (shared || Blank(settings.TLDR.hotkey) ? " h" 2*fHeight - 2 " 0x200" : "") " Center", Lang_Trans("ms_hotkeys"),,, [slop, 0, (slop && (shared || Blank(settings.TLDR.hotkey))), 0], radius)
	
	If !shared && !Blank(settings.TLDR.hotkey)
		Gui_Label(GUI, "xp y+0 w" wHotkey1 " Center gSettings_TLDR2", Lang_Trans("m_hotkeys_exclusive"), "settings_hotkeys omniblock", "hwnd.settings.hotkey_block", [0, 0, slop, 0],,, cButtons, settings.TLDR.hotkey_block)

	Gui_Label(GUI, "ys x+0 w" wShared " Center gSettings_TLDR2", Lang_Trans("global_shared"), "settings_TLDR hotkey shared", "hwnd.settings.hotkey_shared",,,, cButtons, [shared, "White"])
	Gui_Label(GUI, "xp y+0 w" (shared ? 2*wShared : wShared),, "settings_TLDR " (shared ? "z " : "") "hotkey",, [0, 0, 0, (slop && shared)],,, "0x50" cButtons)
	Gui, %GUI%: Font, % "s" settings.general.fSize - 2
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd2 cBlack gSettings_TLDR2", % (shared ? settings.TLDR.z_hotkey : settings.TLDR.hotkey)
	vars.hwnd.settings.hotkey := hwnd2, Gui_AddTooltip(hwnd2, "settings_TLDR " (shared ? "z " : "") "hotkey")
	Gui, %GUI%: Font, % "s" settings.general.fSize

	Gui_Label(GUI, "ys " (shared ? "xp+" wShared : "x+0") " w" wShared " Center gSettings_TLDR2", Lang_Trans("global_separate"), "settings_TLDR hotkey separate", "hwnd.settings.hotkey_separate", [0, slop, 0, 0],,, cButtons, [!shared, "White"])

	If !shared
	{
		Gui_Label(GUI, "xp y+0 w" wShared,, "settings_TLDR z hotkey",, [0, 0, 0, slop],,, "0x50" cButtons)
		Gui, %GUI%: Font, % "s" settings.general.fSize - 2
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border Center HWNDhwnd cBlack gSettings_TLDR2", % settings.TLDR.z_hotkey
		vars.hwnd.settings.z_hotkey := hwnd, Gui_AddTooltip(hwnd, "settings_TLDR z hotkey")
		Gui, %GUI%: Font, % "s" settings.general.fSize
	}

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_misc") " ",,, [1, 0, 1, 0])
	Gui_Label(GUI, "ys x+0 gSettings_TLDR2", " " Lang_Trans("global_troubleshoot") " ", "settings_TLDR debug", "hwnd.settings.debug", [0, 1, 0, 1],,, cButtons, settings.TLDR.debug)

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("global_ui")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs", " " Lang_Trans("global_font") " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_TLDR2", "–", "settings_font-size", "hwnd.settings.font_minus",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" 3*fWidth " Center gSettings_TLDR2", settings.TLDR.fSize, "settings_font-size|", "hwnd.settings.font_reset",,,, cButtons)
	Gui_Label(GUI, "ys x+0 w" fHeight " Center gSettings_TLDR2", "+", "settings_font-size||", "hwnd.settings.font_plus", [0, slop, 0, slop],,, cButtons)

	Gui_Label(GUI, "Section xs w" 2*wStyle + 4*fHeight " Center", Lang_Trans("m_iteminfo_highlight",,, 1), "settings_TLDR colors",, [slop, slop, 0, 0])
	For index, array in settings.TLDR.colors
		Gui_Label(GUI, (InStr("135", A_Index) ? "Section xs y+0" : "ys x+0") " w" wStyle " Center c" array.1, (index = 0 ? Lang_Trans("global_regular") : Lang_Trans("global_style") " " index),,, [0, 0, (slop && A_Index = 5), 0],, "push 000000", array.2)
		, Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_TLDR2",, "settings_generic color double" handle, "hwnd.settings.color_" index "1",,, "push 000000", array.1)
		, Gui_Label(GUI, "ys x+0 w" fHeight " gSettings_TLDR2",, "settings_generic color double1" handle, "hwnd.settings.color_" index "2", [0, 0, 0, (slop && A_Index = 6)],, "push 000000", array.2), handle .= "|"
}

Settings_TLDR2(cHWND)
{
	local
	global vars, settings
	static compat_text

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "font_")
	{
		KeyWait, LButton
		KeyWait, ENTER
	}

	Switch check
	{
		Case "enable":
			IniWrite, % (settings.features.TLDR := !settings.features.TLDR), ini\config.ini, Features, enable tldr-tooltips
			If !Blank(settings.TLDR.hotkey)
			{
				Hotkey, IfWinActive, ahk_group poe_ahk_window
				Hotkey, % "*" (settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR.hotkey), TLDR, % (settings.features.TLDR ? "On" : "Off")
			}
			If WinExist("ahk_id " vars.hwnd.TLDR.main)
				TLDR_Close()
			Settings_menu("tldr-tooltips")

		Case "debug":
			IniWrite, % (settings.TLDR.debug := !settings.TLDR.debug), ini\TLDR.ini, settings, enable debug
			GuiControl, % "+c" (settings.TLDR.debug ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND

		Case "hotkey":
			input := LLK_ControlGet(cHWND), setting := settings.TLDR[settings.TLDR.hotkey_shared ? "z_hotkey" : "hotkey"]
			GuiControl, % (input != setting ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkey_save
			GuiControl, % (input != setting ? "-" : "+") "Hidden", % vars.hwnd.settings.hotkey_save_bar

		Case "z_hotkey":
			input := LLK_ControlGet(cHWND)
			If (StrLen(input) != 1)
				Loop, Parse, % "+!^#"
					input := StrReplace(input, A_LoopField)

			If Blank(input)
				IniWrite, % """""", % "ini" vars.poe_version "\TLDR.ini", settings, toggle highlighting hotkey
			Else If Hotkeys_VK(input)
			{
				settings.TLDR.z_hotkey := input
				IniWrite, % input, ini\TLDR.ini, settings, toggle highlighting hotkey
				GuiControl, +cBlack, % cHWND
			}
			Else GuiControl, +cRed, % cHWND

			GuiControl, movedraw, % cHWND

		Case "hotkey_save":
			input := LLK_ControlGet(vars.hwnd.settings.hotkey), input_check := input
			If (StrLen(input) != 1)
				Loop, Parse, % "+!^#"
					input_check := StrReplace(input_check, A_LoopField)

			If Blank(input_check) || !Hotkeys_VK(input_check)
			{
				WinGetPos, x, y, w, h, % "ahk_id "vars.hwnd.settings.hotkey
				LLK_ToolTip(Lang_Trans("m_hotkeys_error"),, x, y + h,, "red")
				Return
			}

			shared := settings.TLDR.hotkey_shared
			Hotkey, If, WinActive("ahk_id " vars.hwnd.poe_client) || WinActive("ahk_id " vars.hwnd.TLDR.main)
			If (shared && !Blank(settings.TLDR.z_hotkey) || !shared && !Blank(settings.TLDR.hotkey))
				Hotkey, % "*" (!shared && settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR[shared ? "z_hotkey" : "hotkey"]), TLDR_Hotkey, Off

			IniWrite, % """" (settings.TLDR[shared ? "z_hotkey" : "hotkey"] := input) """", ini\TLDR.ini, settings, % (shared ? "toggle highlighting hotkey" : "hotkey")
			settings.TLDR[(shared ? "z_hotkey" : "hotkey") "_single"] := input_check
			Hotkey, % "*" (!shared && settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR[shared ? "z_hotkey" : "hotkey"]), TLDR_Hotkey
			Settings_menu("tldr-tooltips")

		Case "hotkey_block":
			Hotkey, If, WinActive("ahk_id " vars.hwnd.poe_client) || WinActive("ahk_id " vars.hwnd.TLDR.main)
			Hotkey, % "*" (settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR.hotkey), TLDR_Hotkey, Off
			IniWrite, % (settings.TLDR.hotkey_block := !settings.TLDR.hotkey_block), ini\TLDR.ini, settings, block native key-function
			Hotkey, % "*" (settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR.hotkey), TLDR_Hotkey, On
			GuiControl, % "+c" (settings.TLDR.hotkey_block ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND

		Default:
			If RegexMatch(check, "i)hotkey_(shared|separate)")
			{
				type := (InStr(check, "shared") ? "shared" : "separate")
				If (type = "shared") && settings.TLDR.hotkey_shared || (type = "separate") && !settings.TLDR.hotkey_shared
					Return
				If !Blank(settings.TLDR.hotkey) || !Blank(settings.TLDR.z_hotkey)
					Hotkey, If, WinActive("ahk_id " vars.hwnd.poe_client) || WinActive("ahk_id " vars.hwnd.TLDR.main)

				If !Blank(settings.TLDR.hotkey)
					Hotkey, % "*" (settings.TLDR.hotkey_block ? "" : "~") . Hotkeys_Convert(settings.TLDR.hotkey), TLDR_Hotkey, % (type = "shared" ? "Off" : "On")
				If !Blank(settings.TLDR.z_hotkey)
					Hotkey, % "*~" . Hotkeys_Convert(settings.TLDR.z_hotkey), TLDR_Hotkey, % (type = "shared" ? "On" : "Off")

				IniWrite, % (settings.TLDR.hotkey_shared := (InStr(check, "shared") ? 1 : 0)), % "ini" vars.poe_version "\TLDR.ini", settings, shared hotkeys
				Settings_menu("tldr-tooltips")
			}
			Else If InStr(check, "font")
			{
				While GetKeyState("LButton", "P")
				{
					If (control = "reset")
						settings.TLDR.fSize := settings.general.fSize
					Else settings.TLDR.fSize += (control = "minus") ? -1 : 1, settings.TLDR.fSize := (settings.TLDR.fSize < 6) ? 6 : settings.TLDR.fSize
					GuiControl, text, % vars.hwnd.settings.font_reset, % settings.TLDR.fSize
					Sleep 150
				}
				IniWrite, % settings.TLDR.fSize, ini\TLDR.ini, settings, font-size
				LLK_FontDimensions(settings.TLDR.fSize, height, width), settings.TLDR.fWidth := width, settings.TLDR.fHeight := height
			}
			Else If InStr(check, "color_")
			{
				pattern := SubStr(control, 1, 1), type := SubStr(control, 2, 1)
				color := (vars.system.click = 1) ? RGB_Picker(settings.TLDR.colors[pattern][type]) : settings.TLDR.dColors[pattern][type]
				If !Blank(color)
				{
					settings.TLDR.colors[pattern][type] := color
					IniWrite, % settings.TLDR.colors[pattern].1 "," settings.TLDR.colors[pattern].2, ini\TLDR.ini, UI, % "pattern " pattern
					Settings_menu("tldr-tooltips")
				}
			}
			Else LLK_ToolTip("no action: " check)

			If (InStr(check, "color_") || InStr(check, "font")) && vars.hwnd.TLDR.main && WinExist("ahk_id " vars.hwnd.TLDR.main)
				mode := vars.TLDR.last, TLDR%mode%()
	}
}

Settings_unsupported()
{
	local
	global vars, settings

	GUI := "settings_menu" vars.settings.GUI_toggle
	Gui, %GUI%: Font, norm
	Gui, %GUI%: Add, Text, % "Section x" vars.settings.x_anchor " y" vars.settings.ySelection " BackgroundTrans", % "this feature is not available on clients`nwith an unsupported language.`n`nit will be available once a language-`npack for the current language has been`ninstalled.`n`nthese packs have to be created by the`ncommunity. to find out if there are any`nfor your language or how to`ncreate one, click the link below.`n"
	Gui, %GUI%: Font, norm
	hwnd := Gui_Label(GUI, "Section xs gURL cAqua", " github: translations ", "settings_website",, 1,,, settings.general.cButtons), vars.URLs := {(hwnd.text): "https://github.com/Lailloken/Exile-UI/discussions/categories/translations-localization"}
}

Settings_updater()
{
	local
	global vars, settings, json
	static fSize, wCurrent, wNotification

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_updater_version", 2), Lang_Trans("m_updater_version", 3)], fSize, wCurrent, height)
		LLK_PanelDimensions([Lang_Trans("global_notification"), Lang_Trans("m_updater_autocheck")], fSize, wNotification, height)
	}

	If settings.general.dev
		vars.news.file := json.Load(LLK_FileRead("data\announcements.json"))
	GUI := "settings_menu" vars.settings.GUI_toggle, slop := settings.general.slop, stamp := LLK_StringRemove(vars.news.file.messages.1.1.stamp, ":, ,-"), cButtons := settings.general.cButtons, slop := settings.general.slop
	fWidth := settings.general.fWidth, fHeight := settings.general.fHeight, xMargin := vars.settings.xMargin
	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section x" vars.settings.x_anchor " y" vars.settings.ySelection " BackgroundTrans", % Lang_Trans("ms_news") . Lang_Trans("global_colon")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "Section xs ", " " LLK_TimeSince(stamp, A_NowUTC) " ",,, [slop, 0, slop, 0])
	Gui_Label(GUI, "ys x+0", " " vars.news.file.messages.1.1.topic " ",, "hwnd.settings.news_latest",,,, "000000")
	Gui_Label(GUI, "ys x+0 gSettings_updater2", " " Lang_Trans("global_read") " ",, "hwnd.settings.news_read", [0, slop, 0, slop],,, cButtons)
	
	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_updater_version")
	Gui, %GUI%: Font, norm

	width := (StrLen(vars.updater.version.2) > 6 || StrLen(vars.updater.latest.2) > 6 ? 6 : 5)
	Gui_Label(GUI, "Section xs w" wCurrent " Right", Lang_Trans("m_updater_version", 2) " ",,, [slop, 0, 0, 0])
	Gui_Label(GUI, "ys x+0 w" width*fWidth, " " vars.updater.version.2,,, [0, slop, 0, 0],,, 0)
	Gui, %GUI%: Add, Text, % "Hidden ys x+0 w" settings.general.fHeight " h" settings.general.fHeight

	If (enabled := (settings.updater.update_check || settings.general.dev))
		Gui_Label(GUI, "ys w" wNotification " Center gSettings_updater2", Lang_Trans("m_updater_autocheck"), "settings_updater check", "hwnd.settings.update_check", [slop, slop, 0, 0],,, cButtons, !settings.general.dev)

	color := vars.updater.skip && (vars.updater.latest.1 = vars.updater.skip) ? " cYellow" : (IsNumber(vars.updater.latest.1) && vars.updater.latest.1 > vars.updater.version.1) ? " cLime" : ""
	Gui_Label(GUI, "Section xs y+0 w" wCurrent " Right" color, Lang_Trans("m_updater_version", 3) " ",,, [0, 0, slop, 0])
	Gui_Label(GUI, "ys x+0 w" width*fWidth . color, " " vars.updater.latest.2,,,,,, 0)

	Gui, %GUI%: Add, Pic, % "ys x+2 yp+2 hp-4 w-1 Center BackgroundTrans HWNDhwnd", % "HBitmap:*" vars.pics.global.reload
	Gui_Label(GUI, "xp-2 yp-2 w" fHeight " gSettings_updater2",, "settings_updater refresh", "hwnd.settings.update_refresh", [0, slop, 0, slop]), vars.hwnd.help_tooltips["settings_updater refresh|"] := hwnd

	Gui_Label(GUI, "ys w" wNotification " Center gSettings_updater2", Lang_Trans(enabled ? "global_notification" : "m_updater_autocheck"), "settings_updater " (enabled ? "notification" : "check"), "hwnd.settings." (enabled ? "notification" : "update_check"), (!enabled ? slop : [0, 0, slop, slop]),,, cButtons, (enabled && settings.updater.notify))

	If settings.general.dev || GetKeyState("Shift", "P") && GetKeyState("CTRL", "P")
		Gui_Label(GUI, "Section xs gSettings_updater2", " get dev build ",, "hwnd.settings.get_dev", slop,,, cButtons).back, button := 1
	Else If settings.general.dev || GetKeyState("CTRL", "P")
		Gui_Label(GUI, "Section xs gSettings_updater2", " get hotfix ", "settings_updater hotfix unlisted", "hwnd.settings.get_hotfix", slop,,, cButtons), button := 1

	If IsNumber(vars.updater.latest.1) && (vars.updater.latest.1 > vars.updater.version.1) && (vars.updater.latest.1 != vars.updater.skip)
	{
		Gui_Label(GUI, (button ? "ys" : "Section xs") " gSettings_updater2", " " Lang_Trans("m_updater_skip") " ", "settings_updater skip", "hwnd.settings.skip", slop,,, cButtons)
		latest := vars.updater.latest.2, latest := InStr(latest, "hotfix") ? SubStr(latest, 1, InStr(latest, " (hotfix") - 1) : latest
		Gui_Label(GUI, "ys gSettings_updater2 cLime", " " Lang_Trans("global_restart") " ", "settings_updater changelog " latest "|", "hwnd.settings.restart_install2", slop,,, cButtons)
	}

	If IsNumber(vars.updater.latest.1) && IsObject(vars.updater.changelog)
	{
		Gui, %GUI%: Font, underline bold
		Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_updater_recent")
		Gui, %GUI%: Font, % "norm s" settings.general.fSize - 2

		For key, array in UpdateSort()
			Loop 2
			{
				key := StrReplace(key, 0), style := (A_Index = 2 ? "Section xs" : "ys x+" settings.general.fWidth/2) . (RegExMatch(key, "i)major.changes|new.feature") ? " cFFFF00" : "")
				hwnd := Gui_Label(GUI, style, " " StrReplace(key, "&", "&&") " ", "settings_recentchanges " key,, slop)
				ControlGetPos, xControl, yControl, wControl, hControl,, % "ahk_id " hwnd.back
				If (xControl + wControl <= vars.settings.x_anchor + settings.general.fHeight//2 * vars.settings.min_width * 1.33)
					Break
				Else
				{
					GuiControl, +Hidden, % hwnd.text
					GuiControl, +Hidden, % hwnd.back
				}
			}

		Gui, %GUI%: Font, % "underline bold s" settings.general.fSize
		Gui, %GUI%: Add, Text, % "Section xs y+" vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_updater_versions")
		added := {}, selected := vars.updater.selected, selected_sub := SubStr(selected, InStr(selected, ".",, 0) + 1)
		Gui, %GUI%: Font, norm
		Gui, %GUI%: Add, Pic, % "ys hp w-1 HWNDhwnd BackgroundTrans", % "HBitmap:*" vars.pics.global.help
		vars.hwnd.help_tooltips["settings_updater versions"] := hwnd

		For index, val in vars.updater.changelog
		{
			major := SubStr(val.1.1, 1, 5)
			If !added[major]
				If (index >= 5)
					Continue
				Else Gui_Label(GUI, (!added.Count() ? "Section xs" : "ys") " w" 4*fWidth " Center", major,,, [slop, 0, slop, 0],, (InStr(selected, major) ? "insert 00FFFF" : ""))

			minor := SubStr(val.1.2, -1) + 0, color := (selected = major . minor ? " cAqua" : (val.1.3 ? " cFFFF00" : ""))
			Gui_Label(GUI, "ys x+0 w" 2.5*fWidth " gSettings_updater2 Center" color, minor, "settings_updater changelog " major . minor, "hwnd.settings.versionselect_" StrReplace(major, ".", ",") . minor, (minor = 0 ? [0, slop, 0, slop] : ""),, (InStr(selected, major) ? "insert 00FFFF" : ""), cButtons), added[major] := 1
		}
	}

	If vars.updater.selected
	{
		Gui_Label(GUI, "Section xs gSettings_updater2 cAqua", " " Lang_Trans("global_restart", 2) " ", "settings_updater restart", "hwnd.settings.restart_install", slop,, "insert 00FFFF", cButtons).back
		Gui_Label(GUI, "ys gSettings_updater2 cAqua", " " Lang_Trans("m_updater_changelog") " ", "settings_updater full changelog", "hwnd.settings.fullchangelog_" StrReplace(vars.updater.selected, ".", ","), slop,, "insert 00FFFF", cButtons)
	}

	If IsNumber(vars.update.1) && (vars.update.1 < 0)
	{
		Gui, %GUI%: Font, bold underline
		Gui, %GUI%: Add, Text, % "Section xs cRed y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_updater_failed")
		Gui, %GUI%: Font, norm

		If InStr("126", StrReplace(vars.update.1, "-"))
			Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " BackgroundTrans", % Lang_Trans("m_updater_error1") "`n`n" Lang_Trans("m_updater_error1", 2)
		Else If (vars.update.1 = -4)
			Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " BackgroundTrans", % Lang_Trans("m_updater_error2") " " Lang_Trans("m_updater_error2", 2) "`n`n" Lang_Trans("m_updater_error2", 3)
		Else If (vars.update.1 = -3)
			Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " BackgroundTrans", % Lang_Trans("m_updater_error3")
		Else If InStr("5", StrReplace(vars.update.1, "-"))
			Gui, %GUI%: Add, Text, % "Section xs w" settings.general.fWidth * vars.settings.min_width " BackgroundTrans", % Lang_Trans("m_updater_error4") " " Lang_Trans("m_updater_error2", 2) "`n`n" Lang_Trans("m_updater_error2", 3)

		If InStr("35", StrReplace(vars.update.1, "-"))
			Gui_Label(GUI, "Section xs gSettings_updater2", " " Lang_Trans("m_updater_manual") " ", "settings_updater manual", "hwnd.settings.manual", slop,,, cButtons)
			, Gui_Label(GUI, "ys gSettings_updater2", " " Lang_Trans("m_updater_manual", 2) " ", "settings_updater github", "hwnd.settings.github", slop,,, cButtons)
	}

	Gui, %GUI%: Font, bold underline
	Gui, %GUI%: Add, Text, % "Section xs y+"vars.settings.spacing " BackgroundTrans", % Lang_Trans("m_updater_github")
	Gui, %GUI%: Font, norm

	Gui_Label(GUI, "ys gSettings_updater2", " " Lang_Trans("m_updater_github", 2) " ",, "hwnd.settings.githubpage_main", slop,,, cButtons)
	Gui_Label(GUI, "ys gSettings_updater2", " " Lang_Trans("m_updater_github", 3) " ",, "hwnd.settings.releases_page",  slop,,, cButtons)
}

Settings_updater2(cHWND := "")
{
	local
	global vars, settings, Json
	static in_progress, refresh_tick

	If in_progress
		Return
	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If !InStr(check, "skip")
		KeyWait, LButton

	If (check = "news_read")
		Settings_menu("news")
	Else If InStr(check, "githubpage_")
		Run, % "https://github.com/Lailloken/Exile-UI/tree/"control
	Else If (check = "releases_page")
		Run, % "https://github.com/Lailloken/Exile-UI/releases"
	Else If (check = "update_check")
	{
		IniWrite, % (settings.updater.update_check := !settings.updater.update_check), ini\config.ini, settings, update auto-check
		If !settings.updater.update_check
			IniWrite, % (settings.updater.notify := 0), ini\config.ini, settings, update notification
		Settings_menu()
	}
	Else If (check = "update_refresh")
	{
		If vars.updater.latest.2 && (A_TickCount < refresh_tick + 10000 && !settings.general.dev)
			Return
		in_progress := 1, UpdateCheck(1), in_progress := 0, refresh_tick := A_TickCount, Settings_menu("updater")
	}
	Else If InStr(check, "versionselect_")
	{
		vars.updater.selected := StrReplace(control, ",", ".")
		Settings_menu("updater")
	}
	Else If InStr(check, "fullchangelog_")
		Run, % "https://github.com/Lailloken/Exile-UI/releases/tag/v" StrReplace(control, ",", ".")
	Else If InStr(check, "get_")
	{
		If settings.general.dev
			Return
		IniWrite, % control, ini\config.ini, versions, apply update
		Reload
		ExitApp
	}
	Else If InStr(check, "restart_install")
	{
		If InStr(check, 2)
			latest := vars.updater.latest.2, vars.updater.selected := InStr(latest, "hotfix") ? SubStr(latest, 1, InStr(latest, " (hotfix") - 1) : latest
		If !settings.general.dev || LLK_Progress(vars.hwnd.settings.restart_bar, "LButton")
		{
			IniWrite, % vars.updater.selected, ini\config.ini, versions, apply update
			Reload
			ExitApp
		}
	}
	Else If (check = "manual")
	{
		in_progress := 1
		UrlDownloadToFile, % "https://github.com/Lailloken/Exile-UI/archive/refs/tags/v" vars.update.2 ".zip", % "update\update_" vars.updater.target_version.2 ".zip"
		error := ErrorLevel || !FileExist("update\update_" vars.updater.target_version.2 ".zip") ? 1 : 0
		in_progress := 0
		SetTimer, UpdateDownload, Delete
		UpdateDownload("reset")
		If error
		{
			LLK_ToolTip(Lang_Trans("m_updater_download"), 3,,,, "red")
			Return
		}
		Run, explore %A_ScriptDir%
		Run, % "update\update_" vars.updater.target_version.2 ".zip"
		ExitApp
	}
	Else If (check = "github")
	{
		Run, % "https://github.com/Lailloken/Exile-UI/archive/refs/tags/v" vars.update.2 ".zip"
		Run, explore %A_ScriptDir%
		ExitApp
	}
	Else If (check = "skip")
	{
		If (vars.system.click = 1) && LLK_Progress(vars.hwnd.settings.skip_bar, "LButton")
		{
			vars.updater.skip := vars.updater.latest.1, vars.update := [0]
			IniWrite, % vars.updater.latest.1, ini\config.ini, versions, skip
			Settings_menu("updater")
		}
	}
	Else If (check = "notification")
	{
		If (vars.system.click = 2)
			Settings_menu("notifications")
		Else
		{
			IniWrite, % (settings.updater.notify := !settings.updater.notify), ini\config.ini, settings, update notification
			GuiControl, % "+c" (settings.updater.notify ? "Lime" : settings.general.cDisabled), % cHWND
			GuiControl, % "movedraw", % cHWND
		}
	}
	Else LLK_ToolTip("no action")
}

Settings_CharTracking(mode, wEdits := "", yCoord := 0)
{
	local
	global vars, settings
	static fSize, wChar, wChar2

	If (fSize != settings.general.fSize)
	{
		fSize := settings.general.fSize
		LLK_PanelDimensions([Lang_Trans("m_general_character") " ", Lang_Trans("global_info") " ", " " Lang_Trans("global_update") " "], fSize, wChar, hChar,,, 0), wChar -= 2
		LLK_PanelDimensions([Lang_Trans("m_general_character") " ", Lang_Trans("global_league") " ", Lang_Trans("global_info") " ", " " Lang_Trans("global_update") " "], fSize, wChar2, hChar2,,, 0), wChar2 -= 2
	}

	GUI := "settings_menu" vars.settings.GUI_toggle, margin := settings.general.fWidth/4, profile := settings.leveltracker.profile, x_anchor := vars.settings.x_anchor, line1 := vars.settings.line1
	char := settings.leveltracker["guide" profile].info.character, fHeight := settings.general.fHeight, slop := settings.general.slop, build := settings.maptracker.character, radius := settings.general.radius
	cButtons := settings.general.cButtons, cButtons2 := settings.general.cButtons2, level := (mode = "general" || mode = "leveltracker" && settings.general.character = char ? vars.log.level : "")
	If (mode = "general")
		color := " " (vars.log.level ? "cLime" : (settings.general.character ? "cYellow" : "c" settings.general.cDisabled))
	Else color := " " (vars.log.level && settings.general.character = char ? "cLime" : (char ? "cYellow" : "c" settings.general.cDisabled))

	wEdits := (!wEdits ? settings.general.fWidth2 * 18 : wEdits - (mode = "general" ? wChar2 : wChar))
	If (valid_char := (mode = "general" && settings.general.character || mode = "leveltracker" && vars.log.level && settings.general.character && settings.general.character = char))
		LLK_PanelDimensions([vars.log.character_class " (" vars.log.level ")"], settings.general.fSize - 4, wClass, hClass), wEdits := Max(wEdits, wClass)

	style := (mode = "general" ? "xs x" x_anchor . (yCoord ? " y" yCoord + line1 : " y+" line1) : "ys")
	Gui_Label(GUI, "Section " style " w" (mode = "general" ? wChar2 : wChar) " Center" color
		, Lang_Trans("m_general_character"), "settings_" (mode = "general" ? "active character status" : "leveltracker character status"),, [1, 0, (mode = "general" && !settings.general.character), 0], radius)
	Gui, %GUI%: Add, Button, % "Hidden xp yp wp hp Default HWNDhwnd gSettings_CharTracking2", ok
	vars.hwnd.settings.save_buildinfo := hwnd

	If (mode = "general" && settings.general.character || mode = "leveltracker")
		Gui_Label(GUI, (mode = "leveltracker" && !char ? "Hidden " : "") "xp y+0 w" (mode = "general" ? wChar2 : wChar) " Center gSettings_CharTracking2", Lang_Trans("global_update"), "settings_active character whois", ["hwnd.settings.refresh_class", "_bar"], [0, 0, (mode = "general" && !build), 0],,, cButtons)
		, Gui_Label(GUI, (mode = "leveltracker" && !char ? "" : "Hidden ") "xp yp wp",,, ["hwnd.settings.filler", "_bar"])

	Gui_Label(GUI, "ys x+0 w" wEdits,, "settings_" (mode = "general" ? "active character" : "leveltracker character info"),, [0, 1, 0, (mode = "general" && !settings.general.character)],,, "0x50" cButtons2)

	Gui, %GUI%: Font, % "s" settings.general.fSize - (mode = "general" ? 2 : 4)
	char_text := (mode = "general" ? settings.general.character : settings.leveltracker["guide" profile].info.character)
	Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd1 LowerCase gSettings_CharTracking2", % char_text

	If (mode = "general" && settings.general.character || mode = "leveltracker")
		Gui_Label(GUI, "xs xp y+0 wp h" fHeight - 2 " 0x200", " " Lang_Trans("system_parenthesis",, [(level ? level : "00")]) " " (level ? vars.log.character_class : Lang_Trans("m_permission_unknown")), "settings_ascendancy",, [0, 0, 0, (mode = "general" && !build)],,, 0)
	Gui, %GUI%: Font, % "s" settings.general.fSize
	vars.hwnd.settings.charinfo := hwnd1, Gui_AddTooltip(hwnd1, "settings_" (mode = "general" ? "active character" : "leveltracker character info"))

	If vars.log.level && settings.features.maptracker && settings.maptracker.character || (mode = "leveltracker")
	{
		Gui_Label(GUI, "Section xs y+0 w" (mode = "leveltracker" ? wChar : wChar2) " Center", Lang_Trans("global_info"),,, [0, 0, slop, 0], radius)
		Gui, %GUI%: Font, % "s"settings.general.fSize - 2
		build_text := (mode = "general" ? settings.general.build : settings.leveltracker["guide" profile].info.name)
		Gui_Label(GUI, "ys x+0 w" wEdits " h" fHeight - 2,, "settings_" (mode = "general" ? "active build" : "leveltracker profile name"),, [0, 0, 0, slop],,, "0x50" cButtons2)
		Gui, %GUI%: Add, Edit, % "xp yp wp hp Border cBlack HWNDhwnd1 LowerCase gSettings_CharTracking2", % build_text
		Gui, %GUI%: Font, % "s" settings.general.fSize
		vars.hwnd.settings.buildinfo := hwnd1, Gui_AddTooltip(hwnd1, "settings_" (mode = "general" ? "active build" : "leveltracker profile name"))
	}
}

Settings_CharTracking2(cHWND)
{
	local
	global vars, settings
	static char_wait

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	If char_wait
		Return
	char_wait := 1, active := vars.settings.active

	If (check = "refresh_class")
	{
		KeyWait, LButton
		KeyWait, RButton
		If !(char := LLK_ControlGet(vars.hwnd.settings.charinfo))
			Return (char_wait := 0)
		WinActivate, % "ahk_id " vars.hwnd.poe_client
		WinWaitActive, % "ahk_id " vars.hwnd.poe_client
		Clipboard := "/whois " char
		ClipWait, 0.1
		SendInput, {Enter}
		Sleep, 100
		SendInput, ^{a}^{v}{Enter}
		Sleep, 100
		Clipboard := ""
	}
	Else If (check = "charinfo" || check = "buildinfo")
	{
		charinfo := LLK_ControlGet(vars.hwnd.settings.charinfo), buildinfo := LLK_ControlGet(vars.hwnd.settings.buildinfo), profile := settings.leveltracker.profile
		If (active = "leveling tracker" && charinfo . buildinfo != settings.leveltracker["guide" profile].info.character . settings.leveltracker["guide" profile].info.name)
		|| (active = "general" && charinfo . buildinfo != settings.general.character . settings.general.build)
		{
			GuiControl, % "-Hidden", % vars.hwnd.settings.filler
			GuiControl, % "-Hidden", % vars.hwnd.settings.filler_bar
			GuiControl, % "+Hidden", % vars.hwnd.settings.refresh_class
			GuiControl, % "+Hidden", % vars.hwnd.settings.refresh_class_bar
		}
		Else
		{
			GuiControl, % "+Hidden", % vars.hwnd.settings.filler
			GuiControl, % "+Hidden", % vars.hwnd.settings.filler_bar
			GuiControl, % "-Hidden", % vars.hwnd.settings.refresh_class
			GuiControl, % "-Hidden", % vars.hwnd.settings.refresh_class_bar
		}
	}
	Else If (check = "save_buildinfo" || cHWND = "refresh")
		bla := 1
	Else LLK_ToolTip("no action")

	If (check = "save_buildinfo" || check = "refresh_class")
	{
		charinfo := Trim(LLK_ControlGet(vars.hwnd.settings.charinfo), " "), buildinfo := Trim(LLK_ControlGet(vars.hwnd.settings.buildinfo), " "), profile := settings.leveltracker.profile
		If (active = "leveling tracker")
		{
			IniWrite, % """" (settings.leveltracker["guide" profile].info.character := charinfo) """", % "ini" vars.poe_version "\leveling guide" profile ".ini", info, character
			IniWrite, % """" (settings.leveltracker["guide" profile].info.name := buildinfo) """", % "ini" vars.poe_version "\leveling guide" profile ".ini", info, name
			vars.leveltracker.characters[(profile ? profile : 1)] := {"character": charinfo, "build": buildinfo}
		}
		IniWrite, % """" (settings.general.character := charinfo) """", % "ini" vars.poe_version "\config.ini", settings, active character
		IniWrite, % """" (settings.general.build := (Blank(charinfo) ? "" : buildinfo)) """", % "ini" vars.poe_version "\config.ini", settings, active build
	}

	If (check = "save_buildinfo" || cHWND = "refresh" || check = "refresh_class")
	{
		Init_log("refresh")
		If WinExist("ahk_id " vars.hwnd.geartracker.main)
			Geartracker_GUI()
		Else If settings.leveltracker.geartracker && vars.hwnd.geartracker.main
			Geartracker_GUI("refresh")
		If LLK_Overlay(vars.hwnd.leveltracker.main, "check")
			Leveltracker_Progress()
		If settings.features.maptracker && settings.maptracker.character
			Maptracker_GUI()
		If (check != "refresh_class")
			Settings_menu(active)
	}
	char_wait := 0
}

Settings_LeagueSelection(ByRef yCoord, ByRef width)
{
	local
	global vars, settings
	static fSize, wLeague, widths, widths_count

	leagues := vars.leagues, league := settings.general.league, slop := settings.general.slop, radius := settings.general.radius, x_anchor := vars.settings.x_anchor, cButtons := settings.general.cButtons
	objects := [leagues, leagues[league.1], leagues[league.1][league.2], leagues[league.1][league.2][league.3], leagues[league.1][league.2][league.3][league.4]], cButtons2 := settings.general.cButtons2
	fHeight := settings.general.fHeight

	If (fSize != settings.general.fSize) || (widths_count != objects[(vars.poe_version ? 3 : 4)].Count())
	{
		fSize := settings.general.fSize, widths := []
		LLK_PanelDimensions([Lang_Trans("m_general_character") " ", Lang_Trans("global_league") " ", " " Lang_Trans("global_update") " "], fSize, wLeague, hLeague,,, 0)
	}
	widths_count := objects[(vars.poe_version ? 3 : 4)].Count()

	GUI := "settings_menu" vars.settings.GUI_toggle, margin := settings.general.fWidth/4
	hwnd := Gui_Label(GUI, "Section xs x" x_anchor " w" wLeague " Center", Lang_Trans("global_league"), "settings_league selection",, [1, 0, 0, 0], radius)
	Gui_Label(GUI, "xp y+0 w" wLeague " Center gSettings_LeagueSelection2", Lang_Trans("global_update"), "settings_league update", "hwnd.settings.league_update", [0, 0, 1, 0],,, cButtons)
	handle := "|"
	ControlGetPos, xFirst, yFirst, wFirst, hFirst,, % "ahk_id " hwnd.back

	Gui, %GUI%: Font, % "s" fSize - (vars.poe_version ? 0 : 2)
	Loop, % (loops := (vars.poe_version ? 3 : 4))
	{
		outer := A_Index
		If Blank(widths[outer])
		{
			dimensions := []
			For key in objects[outer]
				dimensions.Push(Lang_Trans("global_league_" key))
			LLK_PanelDimensions(dimensions, fSize - (vars.poe_version ? 0 : 2), width, height), widths[outer] := width
		}
		For key in objects[outer]
			hwnd := Gui_Label(GUI, (A_Index = 1 ? "Section ys x+0" : "xs y+0") " w" widths[outer] " h" settings.general.fHeight - 2 . (vars.poe_version ? "" : " 0x200") " Center gSettings_LeagueSelection2" (key = league[outer] ? " cLime" : "")
				, Lang_Trans("global_league_" key), "settings_league selection" handle, "hwnd.settings.leagueselect_" outer "|" key, [0, (outer = loops && A_Index = 1), (count_prev && A_Index = objects[outer].Count() && A_Index > count_prev ? 1 : 0)
				, ((objects[outer + 1].Count() && objects[outer].Count() > objects[outer + 1].Count() || !objects[outer + 1].Count()) && A_Index = objects[outer].Count())],,, cButtons)
			, handle .= "|", count := A_Index
		count_prev := count
	}

	height := settings.general.fHeight * count
	yCoord := yFirst + Max(2*hFirst, height), width := LLK_ControlGetPos(hwnd.back).xMax - xFirst
	Gui, %GUI%: Font, % "s" fSize
}

Settings_LeagueSelection2(cHWND := "")
{
	local
	global vars, settings, json

	check := LLK_HasVal(vars.hwnd.settings, cHWND), control := SubStr(check, InStr(check, "_") + 1)
	KeyWait, LButton
	If InStr(check, "leagueselect_")
	{
		control := StrSplit(control, "|"), settings.general.league[control.1] := control.2, league := settings.general.league
		target := (vars.poe_version ? vars.leagues[league.1][league.2][league.3] : vars.leagues[league.1][league.2][league.3][league.4])
		If !target
			Loop, % (vars.poe_version ? 3 : 4)
				If (A_Index != control.1)
					settings.general.league[A_Index] := settings.general.league0[A_Index]

		For index, val in settings.general.league
			string .= (string ? "|" : "") val
		IniWrite, % """" string """", % "ini" vars.poe_version "\config.ini", settings, league
		Stash_PriceFetch("flush"), vars.economy := {}
		If WinExist("ahk_id " vars.hwnd.stash.main)
			Stash("refresh")
		If WinExist("ahk_id " vars.hwnd.async.main)
			AsyncTrade()
		If WinExist("ahk_id " vars.hwnd.exchange.main)
			Exchange()
		If WinExist("ahk_id " vars.hwnd.lootfilter.main)
			Lootfilter_Editor()
		Settings_menu()
	}
	Else If (check = "league_update")
	{
		KeyWait, LButton
		FileDelete, % "data\global\league update.json"
		UrlDownloadToFile, % "https://raw.githubusercontent.com/Lailloken/Exile-UI/refs/heads/misc/leagues" StrReplace(vars.poe_version, " ", "%20") ".json", % "data\global\league update.json"
		If ErrorLevel || !FileExist("data\global\league update.json")
		{
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "Red")
			Return
		}
		Try file_check := json.Load(LLK_FileRead("data\global\league update.json", 1))

		If !IsObject(file_check)
		{
			LLK_ToolTip(Lang_Trans("global_fail"),,,,, "Red")
			FileDelete, % "data\global\league update.json"
			Return
		}
		FileMove, % "data\global\league update.json", % "data\global\leagues" vars.poe_version ".json", 1
		vars.leagues := json.Load(LLK_FileRead("data\global\leagues" vars.poe_version ".json", 1))
		league := settings.general.league
		If vars.poe_version && !vars.leagues[league.1][league.2][league.3] || !vars.poe_version && !vars.leagues[league.1][league.2][league.3][league.4]
			settings.general.league := settings.general.league0.Clone(), Stash_PriceFetch("flush")
		Settings_menu(), LLK_ToolTip(Lang_Trans("global_success"),,,,, "Lime")
	}
	Else LLK_ToolTip("no action")
}

Settings_WriteTest(cHWND := "")
{
	local
	global vars, settings
	static running

	If running
		Return
	running := 1, HWND_bar := vars.hwnd.settings.bar_writetest, yes := Lang_Trans("m_permission_yes"), no := Lang_Trans("m_permission_no"), unknown := Lang_Trans("m_permission_unknown")
	GuiControl, % "+cGreen", % HWND_bar
	FileRemoveDir, data\write-test\, 1
	If FileExist("data\write-test\")
	{
		running := 0
		Gui_MsgBox("write-test error",, [Lang_Trans("m_permission_error"), Lang_Trans("m_permission_error", 2)])
		Run, explore %A_WorkingDir%\data\
		Return
	}
	status .= Lang_Trans("m_permission_admin") " " (A_IsAdmin ? yes : no) "`n"
	FileCreateDir, data\write-test\
	GuiControl,, % HWND_bar, 100
	sleep, 250
	status .= Lang_Trans("m_permission_folder", 1) " " (FileExist("data\write-test\") ? yes : no) "`n", folder_creation := FileExist("data\write-test\") ? 1 : 0

	FileAppend,, data\write-test.ini
	GuiControl,, % HWND_bar, 200
	sleep, 250
	status .= Lang_Trans("m_permission_ini", 1) " " (FileExist("data\write-test.ini") ? yes : no) "`n", ini_creation := FileExist("data\write-test.ini") ? 1 : 0

	IniWrite, 1, data\write-test.ini, write-test, test
	GuiControl,, % HWND_bar, 300
	sleep, 250
	IniRead, ini_test, data\write-test.ini, write-test, test, 0
	status .= Lang_Trans("m_permission_ini", 2) " " (ini_test ? yes : no) "`n"

	pWriteTest := Gdip_BitmapFromScreen("0|0|100|100"), Gdip_SaveBitmapToFile(pWriteTest, "data\write-test.bmp", 100), Gdip_DisposeImage(pWriteTest)
	GuiControl,, % HWND_bar, 400
	sleep, 250
	status .= Lang_Trans("m_permission_image", 1) " " (FileExist("data\write-test.bmp") ? yes : no) "`n", img_creation := FileExist("data\write-test.bmp") ? 1 : 0

	If folder_creation
	{
		FileRemoveDir, data\write-test\
		sleep, 250
		status .= Lang_Trans("m_permission_folder", 2) " " (!FileExist("data\write-test\") ? yes : no) "`n"
	}
	Else status .= Lang_Trans("m_permission_folder", 2) " " unknown "`n"
	GuiControl,, % HWND_bar, 500

	If ini_creation
	{
		FileDelete, data\write-test.ini
		sleep, 250
		status .= Lang_Trans("m_permission_ini", 3) " " (!FileExist("data\write-test.ini") ? yes : no) "`n"
	}
	Else status .= Lang_Trans("m_permission_ini", 3) " " unknown "`n"
	GuiControl,, % HWND_bar, 600

	If img_creation
	{
		FileDelete, data\write-test.bmp
		sleep, 250
		status .= Lang_Trans("m_permission_image", 2) " " (!FileExist("data\write-test.bmp") ? yes : no)
	}
	Else status .= Lang_Trans("m_permission_image", 2) " " unknown
	GuiControl,, % HWND_bar, 700

	If !A_IsAdmin
		status .= "`n(color:aqua)" Lang_Trans("m_permission_restart") 

	If Gui_MsgBox("write-test results", Lang_Trans("m_permission_header"), StrSplit(status, "`n", " "),, (!A_IsAdmin ? ["yes", "no"] : "")) && !A_IsAdmin
	{
		IniWrite, % vars.settings.active, % "ini" vars.poe_version "\config.ini", Versions, reload settings
		Run *RunAs "%A_AhkPath%" /restart "%A_ScriptFullPath%"
		ExitApp
	}
	GuiControl,, % HWND_bar, % (running := 0)
}
