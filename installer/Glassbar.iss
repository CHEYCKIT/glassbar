#ifndef MyAppVersion
  #define MyAppVersion "0.0.0-dev"
#endif

[Setup]
AppId={{B4E7A2C1-8F3D-4E5A-9C1B-2D6F8A0E3C7D}
AppName=Glassbar
AppVersion={#MyAppVersion}
AppVerName=Glassbar {#MyAppVersion}
AppPublisher=CHEYCKIT
AppPublisherURL=https://github.com/CHEYCKIT/glassbar
AppSupportURL=https://github.com/CHEYCKIT/glassbar/issues
AppUpdatesURL=https://github.com/CHEYCKIT/glassbar/releases
DefaultDirName={autopf}\Glassbar
DefaultGroupName=Glassbar
DisableProgramGroupPage=yes
LicenseFile=..\LICENSE.md
PrivilegesRequired=lowest
ArchitecturesAllowed=x64compatible
ArchitecturesInstallIn64BitMode=x64compatible
AppMutex=TranslucentTabBar_SingleInstance
CloseApplications=yes
CloseApplicationsFilter=TranslucentTabBar.exe
SetupIconFile=..\src\TranslucentTabBar\Assets\AppIcon.ico
UninstallDisplayIcon={app}\TranslucentTabBar.exe
UninstallDisplayName=Glassbar
OutputDir=..\dist
OutputBaseFilename=Glassbar-Setup-x64
Compression=lzma2
SolidCompression=yes
WizardStyle=modern

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked
Name: "startup"; Description: "Launch Glassbar automatically at Windows startup"; GroupDescription: "Startup:"

[Files]
Source: "..\publish\Glassbar-win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Glassbar"; Filename: "{app}\TranslucentTabBar.exe"
Name: "{autodesktop}\Glassbar"; Filename: "{app}\TranslucentTabBar.exe"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "TranslucentTabBar"; ValueData: """{app}\TranslucentTabBar.exe"""; Flags: uninsdeletevalue; Tasks: startup

[Run]
Filename: "{app}\TranslucentTabBar.exe"; Description: "{cm:LaunchProgram,Glassbar}"; Flags: nowait postinstall skipifsilent
