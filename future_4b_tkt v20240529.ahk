#NoEnv  ; Recommended for performance and compatibility with future AutoHotkey releases.
; #Warn  ; Enable warnings to assist with detecting common errors.
SendMode Input  ; Recommended for new scripts due to its superior speed and reliability.
SetWorkingDir %A_ScriptDir%  ; Ensures a consistent starting directory.

tkt_font := 10
odd_font := 15

combo_num =  ||1|2|3|4|5|6|7|8|9|10|11|12|13|14|

hseOddArray := {}

gethseArray_Array := {}

bulan = %A_MM%

; Gui Show coord ____________________________________________________________________________

gui_xpos = 55

gui_ypos = -1080

; ____________________________________________________________________________

guiId = 42

horseTotalGui = 4

vertical_line_height = 160

horizontal_line_length = 568

nextColumnSpacing = 135

; Vertical Line ____________________________________________________________________________

Gui, %guiId%:Add, Text, x25 y0 h%vertical_line_height% 0x11   ;Vertical Line > Etched Gray
Loop, %horseTotalGui%
  {
   Gui, %guiId%:Add, Text, xp+%nextColumnSpacing% yp+0 hp+0 0x11   ;Vertical Line > Etched Gray
  }

;===================================================== prcindex 1

prc_box_width   = 22
prc_box_height  = 18
prc_row_xinit   = 0
prc_row_xpos    = 0
prc_row_yinit   = 0
row_gap = 22

Gui, %guiId%:Font, s12 wbold, Arial
prcindex := 82
Gui, %guiId%:Add, Text, x%prc_row_xinit% y%prc_row_yinit% w%prc_box_width% h%prc_box_height% cwhite +Center, %prcindex%
cntprc = 1
Loop, 4
    {
    prcindex -= 1
    cntprc += 1
    Gui, %guiId%:Add, Text, xp%prc_row_xpos% yp%row_gap% w%prc_box_width% h%prc_box_height% cwhite +Center, %prcindex%
    }    
    
;===================================================== Tkt Show Box

tkt_box_width  = 43     ; main width
tkt_box_height = 18     ; main height

tktww_xpos     = +27     ; position for first ww xpos
tktww_ypos     = -88   ; position for first ww ypos

next_xpos      := nextColumnSpacing    ; x position for next column
next_ypos      = -88    ; x position for next column

col_gap = +0      ; x spacing between column box
row_gap = +22     ; y spacing between each row

; ........... Column ww

Gui, %guiId%:Font, s%tkt_font% wbold, Arial

box_cntt = 0
loop, %horseTotalGui%
   {
   box_cntt += 1
   cntedit = 82
   if (box_cntt = 1)
      {
      Gui, %guiId%:Add, Edit, xp%tktww_xpos% yp%tktww_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%wwrow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%wwrow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   else
      {
      Gui, %guiId%:Add, Edit, xp%next_xpos% yp%next_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%wwrow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%wwrow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   }

; ........... Column wp

tktwp_xpos     = -360   ; position for first wp xpos

box_cntt = 0
loop, %horseTotalGui%
   {
   box_cntt += 1
   cntedit = 82
   if (box_cntt = 1)
      {
      Gui, %guiId%:Add, Edit, xp%tktwp_xpos% yp%next_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%wprow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%wprow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   else
      {
      Gui, %guiId%:Add, Edit, xp%next_xpos% yp%next_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%wprow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%wprow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   }

; ........... Column pp

tktpp_xpos    := tktwp_xpos    ; position for first pp xpos

box_cntt = 0
loop, %horseTotalGui%
   {
   box_cntt += 1
   cntedit = 82
   if (box_cntt = 1)
      {
      Gui, %guiId%:Add, Edit, xp%tktpp_xpos% yp%next_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%pprow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%pprow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   else
      {
      Gui, %guiId%:Add, Edit, xp%next_xpos% yp%next_ypos% w%tkt_box_width% h%tkt_box_height% v%box_cntt%pprow%cntedit% cgray +Center -E0x200 -VScroll, 
      Loop, 4
         {
         cntedit -= 1
         Gui, %guiId%:Add, Edit, xp%col_gap% yp%row_gap% wp+0 hp+0 v%box_cntt%pprow%cntedit% cgray +Center -E0x200 -VScroll, 
         }
      }
   }

;===============================================================================

; Horizontal Line ____________________________________________________________________________

line_yPos = 108
Gui, %guiId%:Add, Text, x1 y%line_yPos% w%horizontal_line_length% 0x10   ;Horizontal Line > Etched Gray below_85

; horse data ________________________________________________________________________

; ........... oddbox

box_width = 35
box_height = 25 

row_xinit = 29
row_yinit := line_yPos + 10
row_xpos  = %next_xpos%
row_ypos  = +0

Gui, %guiId%:Font, s%odd_font%
box_cntt = 1
loop, %horseTotalGui%
   {
   if (box_cntt = 1)
      {
      Gui, %guiId%:Add, Edit, xp%row_xinit% y%row_yinit% w%box_width% h%box_height% v%box_cntt%oddbox cwhite +Center -E0x200 -VScroll, 
      }
   else
      {
      Gui, %guiId%:Add, Edit, xp%row_xpos% yp%row_ypos% w%box_width% h%box_height% v%box_cntt%oddbox cwhite +Center -E0x200 -VScroll, 
      }
      box_cntt += 1
   }

; ........... horse number

horse_number_box_width = 60
horse_number_row_xinit := row_xinit + 43
horse_number_row_yinit = -7
horse_number_row_xpos  = %next_xpos%
; horse_number_row_xpos  = 158
horse_number_row_ypos  = +0

Gui, %guiId%:Font, s25 wbold, Arial
box_cntt = 1
loop, %horseTotalGui%
   {
   if (box_cntt = 1)
      {
      Gui, %guiId%:Add, ComboBox, x%horse_number_row_xinit% yp%horse_number_row_yinit% w%horse_number_box_width% v%box_cntt%horse_number +Center, %combo_num%
      }
   else
      {
      Gui, %guiId%:Add, ComboBox, xp%horse_number_row_xpos% yp%horse_number_row_ypos% w%horse_number_box_width% v%box_cntt%horse_number +Center, %combo_num%
      }
      box_cntt += 1
   }

;===============================================================================

; Horizontal Line ____________________________________________________________________________

Gui, %guiId%:Add, Text, x1 y158 w%horizontal_line_length% 0x10   ;Horizontal Line > Etched Gray below_85
; navigation ________________________________________________________________________

Gui, %guiId%:Font, s8 wbold, Arial
Gui, %guiId%:Add, Edit, cwhite  vvenue_code +Center w40 h22 xp+5 yp+5, 
Gui, %guiId%:Add, Edit, cwhite  vsite_date +Center  w40 h22 xp+45 yp+0, 
Gui, %guiId%:Add, Edit, cwhite  vsite_venue +Center  w40 hp+0 xp+50 yp+0, 3H
Gui, %guiId%:Add, Text, cwhite   +Center  w20 hp+0 xp+50 yp+2, Rc
Gui, %guiId%:Add, ComboBox, vsite_race +Center  w40 xp+20 yp-3, %combo_num%

Gui, %guiId%:Add, Radio, cwhite gapp_start +Center w55 hp+0 xp+70 yp+2, Start
Gui, %guiId%:Add, Button, grerun +Center w80 h20 xp+100 yp+0, NewGui
Gui, %guiId%:Add, Button, ge_xit +Center w40 h20 xp+85 yp+0, X

; gui show ________________________________________________________________________

Gui, %guiId%:Color, Black, Black
Gui, %guiId%:Margin, 0, 5

Gui, %guiId%: -Caption
Gui, %guiId%: Show, x%gui_xpos% y%gui_ypos% h187, BlackBoard_%guiId%
return

;==============================================================================================================================================================
;==============================================================================================================================================================
;==============================================================================================================================================================

app_start:
Gui, %guiId%:Submit, nohide

ControlGetText, site_race, Edit72, BlackBoard_%guiId%
dataFromSCMP(guiId,site_race)

GuiControlGet, vneVar ,, Edit69, Value
GuiControlGet, dateVar ,, Edit70, Value

; loop_count =  65  
; loop, %horseTotalGui%
;    {
;    Random, randNum, 1, 12
;    ControlSetText, Edit%loop_count%, %randNum%, BlackBoard_%guiId%
;    loop_count++
;    }

; MsgBox,,, % "start app `n`nvneVar : " vneVar "`ndateVar : " dateVar "`nRace : " site_race, 1

; gethseArray ________________________________________________________________________

getAllhseArray:

gethseArray_Array := {}

Gui, %guiId%:Submit, nohide
; MsgBox,,, start here, .5

loop_count =  64  
loop, %horseTotalGui%
   {
   loop_count++
   ControlGetText, gethseArray, Edit%loop_count%, BlackBoard_%guiId%
   gethseArray_Array.push(gethseArray)
   ; gethseArray_Array[A_Index]:= gethseArray
   ; MsgBox,, 0280, % "gethseArray #" A_Index " : " gethseArray, 1
   }

; MsgBox,,, % "array length = " gethseArray_Array.Length(), 2

; get odd ________________________________________________________________________

get_odd:

url_get := "https://bet.hkjc.com/racing/getJSON.aspx?type=winplaodds&date=~-!-@&venue=#&start=$&end=$"
StringReplace, url_get, url_get, ~ , %A_YYYY%
StringReplace, url_get, url_get, ! , %bulan%
StringReplace, url_get, url_get, @, %dateVar%
StringReplace, url_get, url_get, #, %vneVar%, All
StringReplace, url_get, url_get, $, %site_race%, All

InOutData :=
WinHttpRequest(url_get, InOutData := "", InOutHeaders := Headers(), "Timeout: 1`nNO_AUTO_REDIRECT")
RegExMatch(InOutData, "s)WIN;(.*)#PLA", url_data)
; msgbox,,0295, % "url_get : " url_get "`n`nInOutData : " InOutData "`n`nurl_data1 : " url_data1, 2

RegExReplace(url_data1, ";",";", oddCount)
totalOddCount := oddCount + 1
; MsgBox,,, % "totalOddCount : " totalOddCount, 2

StringSplit, splitVar, url_data1, `;
; loop, %splitVar0%
   ; {
   ; splitData := splitVar%A_Index%
   ; StringSplit, odd_data, splitData, `=
   ; msgbox,,0306, % "splitData : "  splitData "`n`n" odd_data1 " " odd_data2 " " odd_data3, 2
   ; }


; get tkt ________________________________________________________________________

getserver := "riding168.com"

URLb :="https://datas.*/betdata?race_date=@-~-!&race_type=#&rc=$&m=HK&c=2&lu=0"
      StringReplace, URLb, URLb, * , %getserver%
      StringReplace, URLb, URLb, @ , %dateVar%
      StringReplace, URLb, URLb, ~ , %bulan%
      StringReplace, URLb, URLb, ! , %A_YYYY%
      StringReplace, URLb, URLb, # , %site_venue%
      StringReplace, URLb, URLb, $ , %site_race%

URLe :="https://datas.*/edata?race_date=@-~-!&race_type=#&rc=$&m=HK&c=2&lu=0"
      StringReplace, URLe, URLe, * , %getserver%
      StringReplace, URLe, URLe, @ , %dateVar%
      StringReplace, URLe, URLe, ~ , %bulan%
      StringReplace, URLe, URLe, ! , %A_YYYY%
      StringReplace, URLe, URLe, # , %site_venue%
      StringReplace, URLe, URLe, $ , %site_race%

;================================================================================

bethtml :=
WinHttpRequest(URLb, bethtml := "", InOutHeaders := Headers(), "Timeout: 1`nNO_AUTO_REDIRECT")

eathtml :=
WinHttpRequest(URLe, eathtml := "", InOutHeaders := Headers(), "Timeout: 1`nNO_AUTO_REDIRECT")

; msgbox,,bethtml, % URLb "`n`n" bethtml,10
; msgbox,,eathtml, % URLe "`n`n" eathtml,10

;================================================================================

; main app ________________________________________________________________________

oddBoxCount = 60

For indexCount, hseArray in gethseArray_Array
   {   
   oddBoxCount += 1

   ; MsgBox, % hseArray

   ; MsgBox,,, % "Item #" indexCount " = " hseArray "`n`n" url_data1, 1

   oddget :=
   oddget := splitVar%hseArray%
   StringSplit, splitOdd, oddget, `=

   ControlSetText, Edit%oddBoxCount%, %splitOdd2%, BlackBoard_%guiId%

   ; ww tkt ____________________________________
   
   prc_lmt := 78      
   Loop, 5
      {
      ww_bet := 0
      Loop,
         {
         RegExMatch(bethtml, "s)\\n(\d+)\\t(" hseArray ")\\t(\d|\d+)\\t([^1-9])\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt3 != "")
            {         
            ww_bet += %s_tkt3%    
            StringReplace, bethtml, bethtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }
         
      ww_eat := 0
      Loop,
         {
         RegExMatch(eathtml, "s)\\n(\d+)\\t(" hseArray ")\\t(\d|\d+)\\t([^1-9])\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt3 != "")
            {         
            ww_eat += %s_tkt3%    
            StringReplace, eathtml, eathtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }  
         
         if(ww_bet > 0)
            {
            GuiControl, %guiId%:, %indexCount%wwrow%prc_lmt%, %ww_bet% 
            if (ww_bet >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cred
               GuiControl, %guiId%:Font, %indexCount%wwrow%prc_lmt% 
               GuiControl, %guiId%:, %indexCount%wwrow%prc_lmt%, 999999
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cA9F2A9
               GuiControl, %guiId%:Font, %indexCount%wwrow%prc_lmt%             
               }
            }
         else if(ww_eat > 0)
            {
            GuiControl, %guiId%:, %indexCount%wwrow%prc_lmt%, %ww_eat%  
            if (ww_eat >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cffff00
               GuiControl, %guiId%:Font, %indexCount%wwrow%prc_lmt% 
               GuiControl, %guiId%:, %indexCount%wwrow%prc_lmt%, 999999 
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cgray
               GuiControl, %guiId%:Font, %indexCount%wwrow%prc_lmt%     
               ; if (prc_lmt = 89||prc_lmt = 88||prc_lmt = 87||prc_lmt = 86||prc_lmt = 85)
               if (prc_lmt = 88)
                  {
                  Gui, %guiId%:Font, s%tkt_font% cwhite
                  GuiControl, %guiId%:Font, %indexCount%wwrow%prc_lmt%   
                  }                   
               }  
            }
         else
            {
            GuiControl, %guiId%:, %indexCount%wwrow%prc_lmt%,
            }
         prc_lmt += 1
      } 
   
   ; wp tkt ____________________________________

   prc_lmt := 78      
   Loop, 5
      {
      wp_bet := 0
      Loop,
         {
         RegExMatch(bethtml, "s)\\n(\d+)\\t(" hseArray ")\\t([^0]\d+)\\t([^0]\d+)\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt3 != "")
            {
            wp_bet += %s_tkt3%    
            StringReplace, bethtml, bethtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }
         
      wp_eat := 0
      Loop,
         {
         RegExMatch(eathtml, "s)\\n(\d+)\\t(" hseArray ")\\t([^0]\d+)\\t([^0]\d+)\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt3 != "")
            {
            wp_eat += %s_tkt3%    
            StringReplace, eathtml, eathtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }  
         
         if(wp_bet > 0)
            {
            GuiControl, %guiId%:, %indexCount%wprow%prc_lmt%, %wp_bet%  
            if (wp_bet >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cred
               GuiControl, %guiId%:Font, %indexCount%wprow%prc_lmt%
               GuiControl, %guiId%:, %indexCount%wprow%prc_lmt%, 999999 
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cA9F2A9
               GuiControl, %guiId%:Font, %indexCount%wprow%prc_lmt%             
               }
            }
         else if(wp_eat > 0)
            {
            GuiControl, %guiId%:, %indexCount%wprow%prc_lmt%, %wp_eat%  
            if (wp_eat >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cffff00
               GuiControl, %guiId%:Font, %indexCount%wprow%prc_lmt% 
               GuiControl, %guiId%:, %indexCount%wprow%prc_lmt%, 999999 
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cgray
               GuiControl, %guiId%:Font, %indexCount%wprow%prc_lmt%  
               ; if (prc_lmt = 89||prc_lmt = 88||prc_lmt = 87||prc_lmt = 86||prc_lmt = 85)
               if (prc_lmt = 88)
                  {
                  Gui, %guiId%:Font, s%tkt_font% cwhite
                  GuiControl, %guiId%:Font, %indexCount%wprow%prc_lmt%   
                  }                     
               }
            } 
         else
            {
            GuiControl, %guiId%:, %indexCount%wprow%prc_lmt%,
            }
         prc_lmt += 1
      }    
   
   ; pp tkt ____________________________________

   prc_lmt := 78      
   Loop, 23
      {
      pp_bet := 0
      Loop,
         {
         RegExMatch(bethtml, "s)\\n(\d+)\\t(" hseArray ")\\t([^1-9])\\t([^0]\d+)\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt4 != "")
            {         
            pp_bet += %s_tkt4%    
            StringReplace, bethtml, bethtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }
         
      pp_eat := 0
      Loop,
         {
         RegExMatch(eathtml, "s)\\n(\d+)\\t(" hseArray ")\\t([^1-9])\\t([^0]\d+)\\t(" prc_lmt ")\\t", s_tkt)
         if(s_tkt4 != "")
            {         
            pp_eat += %s_tkt4%    
            StringReplace, eathtml, eathtml, %s_tkt%
            }
         else
            {
            break   
            }           
         }  
         
         if(pp_bet > 0)
            {
            GuiControl, %guiId%:, %indexCount%pprow%prc_lmt%, %pp_bet% 
            if (pp_bet >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cred
               GuiControl, %guiId%:Font, %indexCount%pprow%prc_lmt% 
               GuiControl, %guiId%:, %indexCount%pprow%prc_lmt%, 999999
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cA9F2A9
               GuiControl, %guiId%:Font, %indexCount%pprow%prc_lmt%             
               }
            }
         else if(pp_eat > 0)
            {
            GuiControl, %guiId%:, %indexCount%pprow%prc_lmt%, %pp_eat% 
            if (pp_eat >= 999999) 
               {
               Gui, %guiId%:Font, s%tkt_font% cffff00
               GuiControl, %guiId%:Font, %indexCount%pprow%prc_lmt% 
               GuiControl, %guiId%:, %indexCount%pprow%prc_lmt%, 999999
               }
            else
               {
               Gui, %guiId%:Font, s%tkt_font% cgray
               GuiControl, %guiId%:Font, %indexCount%pprow%prc_lmt%
               ; if (prc_lmt = 89||prc_lmt = 88||prc_lmt = 87||prc_lmt = 86||prc_lmt = 85)
               if (prc_lmt = 88)
                  {
                  Gui, %guiId%:Font, s%tkt_font% cwhite
                  GuiControl, %guiId%:Font, %indexCount%pprow%prc_lmt%   
                  }                  
               }
            } 
         else
            {
            GuiControl, %guiId%:, %indexCount%pprow%prc_lmt%,
            }
         prc_lmt += 1
      }
       ; end ____________________________________
   }
   
Goto, getAllhseArray

Return

;==============================================================================================================================================================
;==============================================================================================================================================================
;==============================================================================================================================================================

;  xxx   xxx  xxx   xxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxx   xxx  xxx  xxx    xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxx   xxx  xxx xxx     xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxx  xxxxxx      xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxxxxxxxx  xxxxxx      xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxx   xxx  xxx xxx     xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxx   xxx  xxx  xxx    xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
;  xxx   xxx  xxx   xxx   xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

dataFromSCMP(id, rcNum)
{

Gui, %id%:Submit, nohide
 
; MsgBox,, 0271, %id% %rcNum%,1

url_get := "https://www.scmp.com/sport/racing/racecard/@"
StringReplace, url_get, url_get, @ , %rcnum%
InOutData :=
WinHttpRequest(url_get, InOutData := "", InOutHeaders := Headers(), "Timeout: 1`nNO_AUTO_REDIRECT")
InOutData := RegExReplace(InOutData, "<script>.*DATA>")
url_venue_data := 
url_venue_data := InOutData

; msgbox,,0275, % url_venue_data, 1

if (url_venue_data = "")
    {
    url_venue_data := URLDownloadToVar(url_get)
    ; MsgBox,,0047, % url_venue_data
    }

RegExMatch(url_venue_data, "s)<div id=""race-table-header"" class=page-racecard>`n\s+<h1>(?P<ddd>\d+) (?P<mmm>.*) (?P<yyy>\d+) - (?P<vne>Happy Valley|Sha Tin)</h1>", field1_)
_yyy :=
_yyy := field1_yyy

month_ := {"January":"01","February":"02","March":"03","April":"04","May":"05","June":"06","July":"07","August":"08","September":"09","October":"10","November":"11","December":"12"}
_mmm := 
_mmm := month_[field1_mmm]

_ddd :=
if(field1_ddd <= 9)
   {
   _ddd .= 0 . field1_ddd
   ControlSetText, Edit70, %_ddd%, BlackBoard_%guiId%
   }
else
   {
   _ddd := field1_ddd
   ControlSetText, Edit70, %_ddd%, BlackBoard_%guiId%
   }

; msgbox,,0070, % _ddd " - " _mmm " - " _yyy, 1

If(field1_vne = "Happy Valley")
   {
   vneCode = HV
;    msgbox,,0075, %vneCode%, 1
   ControlSetText, Edit69, %vneCode%, BlackBoard_%guiId%
   }
Else
   {
   vneCode = ST
;    msgbox,,0082, %vneCode%, 1
   ControlSetText, Edit69, %vneCode%, BlackBoard_%guiId%
   }

;get course data.......................
/*
RegExMatch(url_venue_data, "s)<h1>Race.*?</p>", data1)
RegExMatch(data1, "s)<p>""(?P<course>.*)"" Course, (?P<dist>\d+)", field2_)
IfInString, field2_, "All Weather Track"
   {
   field2_course := "AWT"
   }

courseDist .= vneCode "," field2_course "," field2_dist
IfInString, courseDist, +
StringReplace, courseDist, courseDist, +, \+

; MsgBox,, 0338, % courseDist, 1

courseDataURL := "https://docs.google.com/spreadsheets/d/e/2PACX-1vQUzYHuycnwsFix3k4v76cPIiNJQhlBvTVqj7LoHhsiq44KsEl4X4AQCEBxOGn2ibMp31D0fVLyjSDH/pub?gid=846173712&single=true&output=csv"
whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", courseDataURL, true)
whr.Send()
whr.WaitForResponse()
courseData := ""
courseData := whr.ResponseText

RegExMatch(courseData, "(" courseDist ").*", rc_data)
if (field2_dist >= 1600 && field2_dist < 1800) 
   {
;    Gui, %guiId%:Font, s16 cff9900
;    GuiControl, %guiId%:Font, tv_data
   }
else if (field2_dist >= 1800) 
   {
;    Gui, %guiId%:Font, s16 cred
;    GuiControl, %guiId%:Font, tv_data
   } 
*/
; errorhorse -------------------------------------
/*
errorHorseListURL := "https://docs.google.com/spreadsheets/d/e/2PACX-1vQUzYHuycnwsFix3k4v76cPIiNJQhlBvTVqj7LoHhsiq44KsEl4X4AQCEBxOGn2ibMp31D0fVLyjSDH/pub?gid=0&single=true&output=csv"
; errorHorseListURL := "https://docs.google.com/spreadsheets/d/1gCXp8InLhB85mRZZiaLvKLytYAgW8ZmAgHMKzoYBOYU/export?format=csv"
whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", errorHorseListURL, true)
whr.Send()
whr.WaitForResponse()
errorHorseList := ""
errorHorseList := whr.ResponseText

MsgBox,,, %errorHorseList%, 1
*/
; outsider -------------------------------------
/*
outsider_url := "https://docs.google.com/spreadsheets/d/e/2PACX-1vQUzYHuycnwsFix3k4v76cPIiNJQhlBvTVqj7LoHhsiq44KsEl4X4AQCEBxOGn2ibMp31D0fVLyjSDH/pub?gid=694473226&single=true&output=csv"
outsiderListURL := outsider_url

whr := ComObjCreate("WinHttp.WinHttpRequest.5.1")
whr.Open("GET", outsiderListURL, true)
whr.Send()
whr.WaitForResponse()
outsiderList := ""
outsiderList := whr.ResponseText

MsgBox,,, %outsiderList%,

url_tv := "https://sites.google.com/view/shkhoo"
*/
}

;==============

esc::reload

Pause::
Pause
return

rerun:
Reload
return

99GuiClose:
e_xit:
FileRemoveDir, Jersey, 1
ExitApp
return

;===============================================================================

RButton::Send,{Click,Right}
RButton & LButton::
;!LButton::

CoordMode, Mouse  ; Switch to screen/absolute coordinates.
MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, ahk_id %EWD_MouseWin%
WinGet, EWD_WinState, MinMax, ahk_id %EWD_MouseWin% 
if EWD_WinState = 0  ; Only if the window isn't maximized 
    SetTimer, EWD_WatchMouse, 10 ; Track the mouse as the user drags it.
return

EWD_WatchMouse:
GetKeyState, EWD_LButtonState, LButton, P
if EWD_LButtonState = U  ; Button has been released, so drag is complete.
{
    SetTimer, EWD_WatchMouse, off
    return
}
GetKeyState, EWD_EscapeState, Escape, P
if EWD_EscapeState = D  ; Escape has been pressed, so drag is Destroyled.
{
    SetTimer, EWD_WatchMouse, off
    WinMove, ahk_id %EWD_MouseWin%,, %EWD_OriginalPosX%, %EWD_OriginalPosY%
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode, Mouse
MouseGetPos, EWD_MouseX, EWD_MouseY
WinGetPos, EWD_WinX, EWD_WinY,,, ahk_id %EWD_MouseWin%
SetWinDelay, -1   ; Makes the below move faster/smoother.
WinMove, ahk_id %EWD_MouseWin%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
EWD_MouseStartX := EWD_MouseX  ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return
