!include "MUI2.nsh"
!include "FileFunc.nsh"
!include "LogicLib.nsh"

; --------------------------------
;  App Variables
; --------------------------------
!define PRODUCT_NAME "Bayangol Files"
!define PRODUCT_VERSION "1.0.3"

!define MUI_ICON "installer\icon.ico"
!define MUI_UNICON "installer\icon.ico"

; --------------------------------
;  Custom UI (Header + Sidebar)
; --------------------------------
!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "installer\header.bmp"

!define MUI_WELCOMEFINISHPAGE_BITMAP "installer\sidebar.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "installer\sidebar.bmp"

; --------------------------------
;  Pages
; --------------------------------
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_LICENSE "installer\license.txt"
!insertmacro MUI_PAGE_DIRECTORY
!insertmacro MUI_PAGE_INSTFILES
!insertmacro MUI_PAGE_FINISH

; English only
!insertmacro MUI_LANGUAGE "English"

; --------------------------------
; Dark mode (modern Windows UI tweak)
; --------------------------------
Function .onInit
    ; Enables Windows dark mode (if enabled in OS)
    System::Call 'uxtheme.dll::SetPreferredAppMode(i 2)i .r0'
    System::Call 'uxtheme.dll::AllowDarkModeForWindow(i $HWNDPARENT, i 1)'
FunctionEnd

; --------------------------------
; Uninstaller
; --------------------------------
Section "Uninstall"
    Delete "$INSTDIR\*.*"
    RMDir /r "$INSTDIR"
    RMDir "$INSTDIR"
SectionEnd