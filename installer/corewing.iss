; CoreWing Windows installer (Inno Setup 6.7+).
;
; Built by .github/workflows/windows.yml:
;   ISCC.exe /DAppVersion=2.1.19 /DAppBuild=1835 /DSourceDir=<staged app dir>
;            /DIconFile=<app_icon.ico> /DOutputDir=<dir> /DOutputBase=<file name>
;            installer\corewing.iss
;
; AppId must never change: it is how a new installer finds and upgrades an
; existing installation (and how Windows lists it under installed apps).

#ifndef AppVersion
  #error AppVersion is required (/DAppVersion=x.y.z)
#endif
#ifndef AppBuild
  #error AppBuild is required (/DAppBuild=n)
#endif
#ifndef SourceDir
  #error SourceDir is required (/DSourceDir=...)
#endif
#ifndef IconFile
  #error IconFile is required (/DIconFile=...)
#endif
#ifndef OutputDir
  #define OutputDir "."
#endif
#ifndef OutputBase
  #define OutputBase "CoreWing-setup"
#endif

#define AppName "CoreWing"
#define AppExe "CoreWing.exe"

[Setup]
AppId={{6C1E2B7A-4F3D-4B8E-9A51-2D7C0E9F3A64}
AppName={#AppName}
AppVersion={#AppVersion} ({#AppBuild})
AppVerName={#AppName} {#AppVersion} ({#AppBuild})
VersionInfoVersion={#AppVersion}.{#AppBuild}
VersionInfoProductName={#AppName}
VersionInfoDescription={#AppName} Setup
AppPublisher=CoreWing
AppPublisherURL=https://github.com/MakeSomeFakeNews/corewing-desktop-build
AppSupportURL=https://github.com/MakeSomeFakeNews/corewing-desktop-build
AppUpdatesURL=https://github.com/MakeSomeFakeNews/corewing-desktop-build/releases
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
; Installs for the current user without admin rights by default; the user can
; still choose "install for all users" (Program Files, needs admin).
PrivilegesRequired=lowest
PrivilegesRequiredOverridesAllowed=dialog
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
MinVersion=10.0
OutputDir={#OutputDir}
OutputBaseFilename={#OutputBase}
SetupIconFile={#IconFile}
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
; Ask to close a running CoreWing before files are replaced.
CloseApplications=yes
RestartApplications=no
ShowLanguageDialog=auto

[Languages]
; First entry is the fallback when the Windows UI language matches neither.
Name: "chinesesimplified"; MessagesFile: "ChineseSimplified.isl"
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[InstallDelete]
; Flutter assets of the previous version; the new ones are copied right after.
; User data lives in Documents\CoreWing and AppData, never under {app}.
Type: filesandordirs; Name: "{app}\data"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExe}"; Tasks: desktopicon

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent
