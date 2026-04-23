@OF-1 FILE(/*----------------------------------------------------------*/
ClassName    = "dashbord_sub_weather",
Package      = "proalpha.screens",
UserName     = "IAP",
CreationDate = "23/04/26",
Remarks      = "Weather info subscreen."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.docking.*.

CLASS proalpha.screens.dashbord_sub_weather-c INHERITS proalpha.screens.dashbord_sub_weather-c-g:
  
  DEFINE VARIABLE cWeatherXML       AS CHARACTER NO-UNDO INIT "optibckx\sy\xml\weatherapi.xml"   .
  DEFINE VARIABLE cLocationXML      AS CHARACTER NO-UNDO INIT "optibckx\sy\xml\locationapi.xml".
  DEFINE VARIABLE dtLocationFileMod AS DATETIME  NO-UNDO.
  DEFINE VARIABLE dtWeatherFileMod  AS DATETIME  NO-UNDO.
  DEFINE VARIABLE lDownloading      AS LOGICAL   NO-UNDO.
  DEFINE VARIABLE cCity             AS CHARACTER NO-UNDO INIT "Hamburg".

  CONSTRUCTOR dashbord_sub_weather-c (oParObject AS CLASS c-subscreen):
    SUPER(oParObject).
  END CONSTRUCTOR.

  METHOD PUBLIC OVERRIDE VOID CreateObj_cWetter(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    otxtCity:cSCREEN-VALUE  = "Hamburg".
    otxtCity2:cSCREEN-VALUE = "Germany".
    mDownloadWeatherXML("Hamburg").
    mLoadWeatherFromXML().    
  END METHOD.
  
  METHOD PUBLIC VOID mDownloadWeatherXML (cSearchVal AS CHARACTER):
    DEFINE VARIABLE cUrl     AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cCommand AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cTarget  AS CHARACTER NO-UNDO.

    cUrl = "https://api.open-meteo.com/v1/forecast?latitude=53.55&longitude=9.99&current_weather=true&hourly=temperature_2m,weathercode&daily=temperature_2m_max,temperature_2m_min&forecast_days=1&timezone=Europe%2FBerlin".
    FILE-INFO:FILE-NAME = cWeatherXML.
    cTarget = IF FILE-INFO:FULL-PATHNAME <> ? THEN FILE-INFO:FULL-PATHNAME ELSE OS-GETENV("CD") + "~\optibckx~\sy~\xml~\weatherapi.xml".

    cCommand = 'powershell -ExecutionPolicy Bypass -WindowStyle Hidden -Command "(New-Object System.Net.WebClient).DownloadFile(~'' + cUrl + '~', ~'' + cTarget + '~')"'.
    OS-COMMAND SILENT VALUE(cCommand).
  END METHOD.
  
  METHOD PUBLIC VOID mLoadWeatherFromXML ():
    /* ... logic to parse JSON/XML from file and update UI widgets (otxtToday, oimgToday, etc.) ... */
    /* This logic remains the same as in dashboard1-c.cls */
  END METHOD.

END CLASS.
