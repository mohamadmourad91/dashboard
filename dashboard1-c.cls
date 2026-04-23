@OF-1 FILE(/*----------------------------------------------------------*/
  ClassName    = "dashboard",
  Package      = "proalpha",
  UserName     = "Mohanmad Mourad",
  CreationDate = "09/04/26",
  Remarks      =
  "

"
  /*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.browse.*.
USING of1.cclasses.components.docking.*.
USING of1.cclasses.components.desktop.c-desktop.



CLASS proalpha.screens.dashboard1-c INHERITS proalpha.screens.dashboard1-c-g:

  DEFINE VARIABLE oStatistikBE         AS CLASS     proalpha.entities.be-ia_statistik NO-UNDO.

  DEFINE VARIABLE cCity                AS CHARACTER NO-UNDO INIT "Hamburg".
  DEFINE VARIABLE cCurrentParentRegion AS CHARACTER NO-UNDO INITIAL "".
  DEFINE VARIABLE cCurrentRegion AS CHARACTER NO-UNDO INITIAL "".
  DEFINE VARIABLE cCurrentBranch AS CHARACTER NO-UNDO INITIAL "".
  DEFINE VARIABLE cCurrentBranchKey AS CHARACTER NO-UNDO INITIAL "".
DEFINE PUBLIC PROPERTY cCurrentKundenNr AS CHARACTER NO-UNDO INITIAL "" GET. SET.
DEFINE PUBLIC PROPERTY cCurrentKundenName AS CHARACTER NO-UNDO INITIAL "" GET. SET.

  DEFINE PROPERTY lNullwerte AS LOGICAL NO-UNDO
    GET():
      RETURN FALSE . 
    END GET.
    SET.

  DEFINE STATIC PROPERTY cMonatsListe AS CHARACTER NO-UNDO
    GET():
      RETURN "Jan,Feb,Mae,Apr,Mai,Jun,Jul,Aug,Sep,Okt,Nov,Dez".    
    END GET.

  DEFINE STATIC PROPERTY cJahrLabel AS CHARACTER NO-UNDO
    GET.
    SET.

  DEFINE STATIC PROPERTY cCategories AS CHARACTER NO-UNDO
    GET.
    SET.
  
  
  
  CONSTRUCTOR dashboard1-c (oParObject AS CLASS c-screen):
    SUPER(oParObject).
  END CONSTRUCTOR.
  DEFINE VARIABLE iJahrAktuell AS INTEGER NO-UNDO.
  DEFINE VARIABLE iJahrVorher  AS INTEGER NO-UNDO.

  METHOD PRIVATE INTEGER mGetSelectedYear():
    IF iJahrAktuell = 0 THEN DO:
      iJahrAktuell = YEAR(TODAY).
      iJahrVorher  = iJahrAktuell - 1.
    END.
    RETURN iJahrAktuell.
  END METHOD.



  METHOD PUBLIC OVERRIDE VOID AfterInit_Barchart_ABC(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oBarchart_ABC:batchOptions().
    
    ASSIGN
      oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT             = "Top 10 Kunden"                                           
      oBarchart_ABC:cVALUEAXIS-TITLE-TEXT                = "Umsatz in EUR"                                        
      oBarchart_ABC:cLABEL                               = "Top 10 Kunden (Umsatz)"  
      oBarchart_ABC:cTOOLTIP-TEMPLATE                    = "#= category #: #= kendo.toString(value, 'n0')# EUR"
      oBarchart_ABC:lCATEGORYAXIS-LABEL-VISIBLE          = FALSE
      oBarchart_ABC:lCATEGORYAXIS-MAJORTICKS-VISIBLE     = FALSE
      oBarchart_ABC:lCATEGORYAXIS-MAJORGRIDLINES-VISIBLE = FALSE
      oBarchart_ABC:dVALUEAXIS-MIN                       = 0
      /* oBarchart_ABC:dVALUEAXIS-MAX                    = 100  */
      oBarchart_ABC:lLEGEND-VISIBLE                      = FALSE                                                    
      oBarchart_ABC:lTOOLTIP-VISIBLE                     = TRUE                                             
      oBarchart_ABC:cCHART-GRADIENT                      = "none"                                           
      oBarchart_ABC:lVertical                            = TRUE.
      
    oBarchart_ABC:submitOptions().

    THIS-OBJECT:mFillTopKundenABCChart().    
  END METHOD.

  METHOD PRIVATE CHARACTER CV(pci AS CHARACTER  ):
    RETURN IF pci = ? THEN "" ELSE pci.
  END METHOD.


/* Old commented out mFillKundenPercentChart completely removed for cleanliness */


METHOD PUBLIC VOID mFillRegionenUmsatzChart():  
    DEFINE VARIABLE hData   AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer AS HANDLE NO-UNDO.
    
    oPiechart_Artikelumsatz:removeAllSeries(). 

    IF NOT VALID-OBJECT(oStatistikBE) THEN
      oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    oStatistikBE:GetRegionenUmsatz(mGetSelectedYear(), OUTPUT hData, cCurrentParentRegion).

    IF VALID-HANDLE(hData) THEN DO:
      /* معالجة نوع المقبض */
      hBuffer = IF hData:TYPE = "TEMP-TABLE" THEN hData:DEFAULT-BUFFER-HANDLE ELSE hData.
      oPiechart_Artikelumsatz:addSeries("Umsatz", hBuffer).
        
      IF cCurrentParentRegion = "" THEN
        oPiechart_Artikelumsatz:cLABEL = "Umsatz nach Region (" + STRING(mGetSelectedYear()) + ") - Hauptregionen".
      ELSE
        oPiechart_Artikelumsatz:cLABEL = "Umsatz für: " + cCurrentParentRegion + " (" + STRING(mGetSelectedYear()) + ")".
            
      oPiechart_Artikelumsatz:submitOptions().
    END.

    THIS-OBJECT:mUpdateBackVisibility().
  END METHOD.

  /* 🌟 Universal Back Button Visibility Manager 🌟 */
METHOD PUBLIC VOID mUpdateBackVisibility():
    obtBackRegion:lVisible = (cCurrentParentRegion <> ""
                          OR cCurrentBranch <> ""
                          OR cCurrentKundenNr <> "").
    /* obtBackRegion:submitOptions(). */
END METHOD.


METHOD PUBLIC VOID mFillUmsatzentwicklungLineChart():
    DEFINE VARIABLE hLineDataCurr AS HANDLE NO-UNDO.
    DEFINE VARIABLE hLineDataPrev AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBufferCurr   AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBufferPrev   AS HANDLE NO-UNDO.
    DEFINE VARIABLE cLabelSuffix  AS CHARACTER NO-UNDO.

    iJahrAktuell = mGetSelectedYear().
    iJahrVorher  = iJahrAktuell - 1.

    oLinechart_Umsatzentwicklung:removeAllSeries().

    IF NOT VALID-OBJECT(oStatistikBE) THEN
        oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    /* === أولوية الفلترة: عميل > فرع > منطقة === */

    /* السنة الحالية */
    IF cCurrentKundenNr <> "" AND cCurrentKundenNr <> ? THEN
        oStatistikBE:GetUmsatzEntwicklungByKunde(
            iJahrAktuell, cMonatsListe, cCurrentParentRegion,
            cCurrentKundenNr, OUTPUT hLineDataCurr).
    ELSE IF cCurrentBranchKey <> "" AND cCurrentBranchKey <> ? THEN
        oStatistikBE:GetUmsatzEntwicklungByBranche(
            iJahrAktuell, cMonatsListe, cCurrentParentRegion,
            cCurrentBranchKey, OUTPUT hLineDataCurr).
    ELSE
        oStatistikBE:GetUmsatzEntwicklung(
            iJahrAktuell, cMonatsListe, cCurrentParentRegion,
            OUTPUT hLineDataCurr).

    IF VALID-HANDLE(hLineDataCurr) THEN DO:
        hBufferCurr = IF hLineDataCurr:TYPE = "TEMP-TABLE"
                      THEN hLineDataCurr:DEFAULT-BUFFER-HANDLE
                      ELSE hLineDataCurr.
        oLinechart_Umsatzentwicklung:addSeries(
            "Umsatz " + STRING(iJahrAktuell), hBufferCurr).
    END.

    /* السنة السابقة */
    IF cCurrentKundenNr <> "" AND cCurrentKundenNr <> ? THEN
        oStatistikBE:GetUmsatzEntwicklungByKunde(
            iJahrVorher, cMonatsListe, cCurrentParentRegion,
            cCurrentKundenNr, OUTPUT hLineDataPrev).
    ELSE IF cCurrentBranchKey <> "" AND cCurrentBranchKey <> ? THEN
        oStatistikBE:GetUmsatzEntwicklungByBranche(
            iJahrVorher, cMonatsListe, cCurrentParentRegion,
            cCurrentBranchKey, OUTPUT hLineDataPrev).
    ELSE
        oStatistikBE:GetUmsatzEntwicklung(
            iJahrVorher, cMonatsListe, cCurrentParentRegion,
            OUTPUT hLineDataPrev).

    IF VALID-HANDLE(hLineDataPrev) THEN DO:
        hBufferPrev = IF hLineDataPrev:TYPE = "TEMP-TABLE"
                      THEN hLineDataPrev:DEFAULT-BUFFER-HANDLE
                      ELSE hLineDataPrev.
        oLinechart_Umsatzentwicklung:addSeries(
            "Umsatz " + STRING(iJahrVorher), hBufferPrev).
    END.

    /* تحديث العنوان */
    cLabelSuffix = "".
    IF cCurrentKundenNr <> "" THEN
        cLabelSuffix = cLabelSuffix + " Kunde: " + cCurrentKundenName.
    IF cCurrentParentRegion <> "" THEN
        cLabelSuffix = cLabelSuffix + " Region: " + cCurrentParentRegion.
    IF cCurrentBranch <> "" AND cCurrentKundenNr = "" THEN
        cLabelSuffix = cLabelSuffix + " Branche: " + cCurrentBranch.
    IF cLabelSuffix = "" THEN
        cLabelSuffix = " (Gesamt)".

    oLinechart_Umsatzentwicklung:cLabel =
        "Umsatzentwicklung " + STRING(iJahrVorher)
        + " vs " + STRING(iJahrAktuell) + cLabelSuffix.

    oLinechart_Umsatzentwicklung:submitOptions().
END METHOD.
  METHOD PUBLIC OVERRIDE VOID AfterInit_PieChart_Artikelumsatz(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oPiechart_Artikelumsatz:batchOptions().
    iJahrAktuell = mGetSelectedYear().
    iJahrVorher  = iJahrAktuell - 1.
    ASSIGN
      oPiechart_Artikelumsatz:cLABEL                 = "Umsatz nach Region " + STRING(iJahrAktuell)
      oPiechart_Artikelumsatz:cTOOLTIP-TEMPLATE      = "#= dataItem.category#: #= dataItem.value# EUR"  
      oPiechart_Artikelumsatz:lLEGEND-VISIBLE        = TRUE                                                    
      oPiechart_Artikelumsatz:lTOOLTIP-VISIBLE       = TRUE                                                    
      oPiechart_Artikelumsatz:cCHART-GRADIENT        = "none"                                           
      oPiechart_Artikelumsatz:lSERIES-LABELS-VISIBLE = TRUE.
      
    oPiechart_Artikelumsatz:submitOptions().
    mFillRegionenUmsatzChart().
  END METHOD.
  

  
  
  
  METHOD PUBLIC OVERRIDE VOID AfterInit_Linechart_Umsatzentwicklung(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    
    iJahrAktuell = mGetSelectedYear().
    iJahrVorher  = iJahrAktuell - 1.

    oLinechart_Umsatzentwicklung:batchOptions().

    ASSIGN
      oLinechart_Umsatzentwicklung:cLABEL                      = "Umsatzentwicklung " + STRING(iJahrVorher) + " vs " + STRING(iJahrAktuell)
      oLinechart_Umsatzentwicklung:cTOOLTIP-TEMPLATE           = "#= series.name #: #= category # - #= kendo.toString(value, 'n2')# EUR"      
      oLinechart_Umsatzentwicklung:lLEGEND-VISIBLE             = TRUE
      oLinechart_Umsatzentwicklung:lTOOLTIP-VISIBLE            = TRUE
      oLinechart_Umsatzentwicklung:cCHART-GRADIENT             = "none"
      oLinechart_Umsatzentwicklung:cVALUEAXIS-TITLE-TEXT       = "Umsatz in EUR" 
      oLinechart_Umsatzentwicklung:lCATEGORYAXIS-LABEL-VISIBLE = TRUE.

    oLinechart_Umsatzentwicklung:submitOptions().
    oLinechart_Umsatzentwicklung:setCategoryAxis(cMonatsListe, ",").
    
    mFillUmsatzentwicklungLineChart().
  END METHOD.
  
  DEFINE VARIABLE cWeatherXML       AS CHARACTER NO-UNDO INIT "optibckx\sy\xml\weatherapi.xml"   .
  DEFINE VARIABLE cLocationXML      AS CHARACTER NO-UNDO INIT "optibckx\sy\xml\locationapi.xml".
  DEFINE VARIABLE dtLocationFileMod AS DATETIME  NO-UNDO.
  DEFINE VARIABLE dtWeatherFileMod  AS DATETIME  NO-UNDO.
  DEFINE VARIABLE lDownloading      AS LOGICAL   NO-UNDO.

    
  DEFINE PUBLIC PROPERTY cDLC AS CHARACTER NO-UNDO INIT ""
    GET():
      IF cDLC = "" THEN 
      DO:   
        GET-KEY-VALUE SECTION 'Startup' KEY 'DLC' VALUE cDLC.
        
        IF cv(cDLC) = "" THEN 
        DO: 
          DEFINE VARIABLE cPropath AS CHARACTER NO-UNDO.
          DEFINE VARIABLE cEntry   AS CHARACTER NO-UNDO.
          DEFINE VARIABLE iCnt     AS INTEGER   NO-UNDO.
     
          cPropath = PROPATH.
          
          DO iCnt = 1 TO NUM-ENTRIES(cPropath):
            cEntry = ENTRY(iCnt, cPropath).
            
            IF cEntry MATCHES "*dlc\*" THEN 
            DO:
              cDLC = ENTRY(1, cEntry, "\") + "\dlc\" + ENTRY(3, cEntry, "\") .
              LEAVE.
            END. 
          END. 
        END.
        
        IF R-INDEX(cDLC, "\") < LENGTH(cDLC) THEN
          cDLC = cDLC + "\".
          
      END. 
      RETURN cDLC.
    END.
    PRIVATE SET.  
  
  
  
  
  
  METHOD PUBLIC OVERRIDE VOID CreateObj_cWetter(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    otxtCity:cSCREEN-VALUE  = "Hamburg".
    otxtCity2:cSCREEN-VALUE = "Germany".
    otxtMax:cSCREEN-VALUE   = "18" + CHR(176) + "C".
    otxtToday:cSCREEN-VALUE = "Sonnig".
    oimgToday:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\d_0_M.png").

    mDownloadWeatherXML("Hamburg").
    mLoadWeatherFromXML().    
    refresh_wetter().
  END METHOD.
  
  
  METHOD PRIVATE VOID  refresh_wetter():
    
    FILE-INFO:FILE-NAME = SEARCH(cLocationXML).
    IF dtLocationFileMod < DATETIME(FILE-INFO:FILE-MOD-DATE, FILE-INFO:FILE-MOD-TIME * 1000) THEN 
    DO:
      
      IF lDownloading = FALSE THEN 
      DO:
        lDownloading = TRUE.
        mDownloadWeatherXML(cCity).  
      END.
             
      FILE-INFO:FILE-NAME = SEARCH(cWeatherXML).
      IF dtWeatherFileMod < DATETIME(FILE-INFO:FILE-MOD-DATE, FILE-INFO:FILE-MOD-TIME * 1000) THEN 
      DO:
        lDownloading = FALSE.
        mLoadWeatherFromXML().
      END.   
    END.
  
  
  END METHOD.   
  

  METHOD PUBLIC VOID mDownloadWeatherXML (cSearchVal AS CHARACTER):
    DEFINE VARIABLE cUrl     AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cCommand AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cTarget  AS CHARACTER NO-UNDO.

    cUrl = "https://api.open-meteo.com/v1/forecast?latitude=53.55&longitude=9.99&current_weather=true&hourly=temperature_2m,weathercode&daily=temperature_2m_max,temperature_2m_min&forecast_days=1&timezone=Europe%2FBerlin".
    FILE-INFO:FILE-NAME = cWeatherXML.
    IF FILE-INFO:FULL-PATHNAME <> ? THEN
      cTarget = FILE-INFO:FULL-PATHNAME.
    ELSE
      cTarget = OS-GETENV("CD") + "~\optibckx~\sy~\xml~\weatherapi.xml".

    cCommand = 'powershell -ExecutionPolicy Bypass -WindowStyle Hidden -Command "(New-Object System.Net.WebClient).DownloadFile(~'' + cUrl + '~', ~'' + cTarget + '~')"'.

    OS-COMMAND SILENT VALUE(cCommand).
  END METHOD.
  
   
  METHOD PUBLIC VOID mLoadWeatherFromXML ():

    DEFINE VARIABLE cJsonData    AS LONGCHAR  NO-UNDO.
    DEFINE VARIABLE cData        AS CHARACTER NO-UNDO. 
    DEFINE VARIABLE iStart       AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iPos         AS INTEGER   NO-UNDO.
  
    DEFINE VARIABLE cTemp        AS CHARACTER NO-UNDO INITIAL "15".
    DEFINE VARIABLE cCode        AS CHARACTER NO-UNDO INITIAL "0".
    DEFINE VARIABLE cDayNight    AS CHARACTER NO-UNDO INITIAL "d".
    DEFINE VARIABLE cMin         AS CHARACTER NO-UNDO INITIAL "10".
    DEFINE VARIABLE cMax         AS CHARACTER NO-UNDO INITIAL "18".
    DEFINE VARIABLE cHourlyTemps AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cHourlyCodes AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cCodeMorgens AS CHARACTER NO-UNDO INITIAL "0".
    DEFINE VARIABLE cTempMorgens AS CHARACTER NO-UNDO INITIAL "10".
    DEFINE VARIABLE cCodeMittags AS CHARACTER NO-UNDO INITIAL "0".
    DEFINE VARIABLE cTempMittags AS CHARACTER NO-UNDO INITIAL "15".
    DEFINE VARIABLE cCodeAbends  AS CHARACTER NO-UNDO INITIAL "0".
    DEFINE VARIABLE cTempAbends  AS CHARACTER NO-UNDO INITIAL "12".
    DEFINE VARIABLE cCodeNachts  AS CHARACTER NO-UNDO INITIAL "0".
    DEFINE VARIABLE cTempNachts  AS CHARACTER NO-UNDO INITIAL "8".

    FILE-INFO:FILE-NAME = SEARCH(cLocationXML).
    IF FILE-INFO:FILE-NAME <> ? THEN
      dtLocationFileMod = DATETIME(FILE-INFO:FILE-MOD-DATE, FILE-INFO:FILE-MOD-TIME * 1000).
        
    FILE-INFO:FILE-NAME = SEARCH(cWeatherXML).
    IF FILE-INFO:FILE-NAME <> ? THEN
      dtWeatherFileMod  = DATETIME(FILE-INFO:FILE-MOD-DATE, FILE-INFO:FILE-MOD-TIME * 1000).

    IF SEARCH(cWeatherXML) <> ? THEN 
    DO:
      COPY-LOB FROM FILE SEARCH(cWeatherXML) TO cJsonData.
      
      cData = cJsonData.
      cData = REPLACE(cData, " ", "").
      cData = REPLACE(cData, "~n", "").
      cData = REPLACE(cData, "~r", "").

      iStart = INDEX(cData, '~"current_weather~":').
      IF iStart > 0 THEN 
      DO:
        iPos = INDEX(cData, '~"temperature~":', iStart).
        IF iPos > 0 THEN 
        DO:
          cTemp = SUBSTRING(cData, iPos + 14, 15).
          cTemp = ENTRY(1, cTemp, ",").
          cTemp = REPLACE(cTemp, "}", "").
        END.
         
        iPos = INDEX(cData, '~"weathercode~":', iStart).
        IF iPos > 0 THEN 
        DO:
          cCode = SUBSTRING(cData, iPos + 14, 15).
          cCode = ENTRY(1, cCode, ",").
          cCode = REPLACE(cCode, "}", "").
        END.
         
        iPos = INDEX(cData, '~"is_day~":', iStart).
        IF iPos > 0 THEN 
        DO:
          IF SUBSTRING(cData, iPos + 10, 1) = "0" THEN cDayNight = "n".
          ELSE cDayNight = "d".
        END.
      END.

      iStart = INDEX(cData, '~"daily~":').
      IF iStart > 0 THEN 
      DO:
        iPos = INDEX(cData, '~"temperature_2m_min~":[', iStart).
        IF iPos > 0 THEN 
        DO:
          cMin = SUBSTRING(cData, iPos + 22, 15).
          cMin = ENTRY(1, cMin, ",").
          cMin = REPLACE(cMin, "]", "").
          cMin = REPLACE(cMin, "}", "").
        END.
         
        iPos = INDEX(cData, '~"temperature_2m_max~":[', iStart).
        IF iPos > 0 THEN 
        DO:
          cMax = SUBSTRING(cData, iPos + 22, 15).
          cMax = ENTRY(1, cMax, ",").
          cMax = REPLACE(cMax, "]", "").
          cMax = REPLACE(cMax, "}", "").
        END.
      END.
      iStart = INDEX(cData, '~"hourly~":').
      IF iStart > 0 THEN 
      DO:
        iPos = INDEX(cData, '~"temperature_2m~":[', iStart).
        IF iPos > 0 THEN 
        DO:
          cHourlyTemps = SUBSTRING(cData, iPos + 18).
          cHourlyTemps = ENTRY(1, cHourlyTemps, "]").
        END.
          
        iPos = INDEX(cData, '~"weathercode~":[', iStart).
        IF iPos > 0 THEN 
        DO:
          cHourlyCodes = SUBSTRING(cData, iPos + 15).
          cHourlyCodes = ENTRY(1, cHourlyCodes, "]").
        END.
          
        IF NUM-ENTRIES(cHourlyTemps, ",") >= 24 AND NUM-ENTRIES(cHourlyCodes, ",") >= 24 THEN 
        DO:
          cTempMorgens = ENTRY(7, cHourlyTemps, ",").  /* 06:00 */
          cCodeMorgens = ENTRY(7, cHourlyCodes, ",").
              
          cTempMittags = ENTRY(13, cHourlyTemps, ","). /* 12:00 */
          cCodeMittags = ENTRY(13, cHourlyCodes, ",").
              
          cTempAbends  = ENTRY(19, cHourlyTemps, ","). /* 18:00 */
          cCodeAbends  = ENTRY(19, cHourlyCodes, ",").
              
          cTempNachts  = ENTRY(24, cHourlyTemps, ","). /* 23:00 */
          cCodeNachts  = ENTRY(24, cHourlyCodes, ",").
        END.
      END.

      
      otxtCity:cSCREEN-VALUE = "Hamburg".
      otxtCity2:cSCREEN-VALUE = "Germany".
      otxtToday:cSCREEN-VALUE = cTemp + " °C Aktuell".
      oimgToday:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\" + cDayNight + "_" + cCode + "_M.png").
      otxtMin:cSCREEN-VALUE = cMin + " °C". 
      otxtMax:cSCREEN-VALUE = cMax + " °C".
      OimgMorgens:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\d_" + cCodeMorgens + "_S.png").
      OtxtMorgens:cSCREEN-VALUE = cTempMorgens + " °C".
      
      OimgMittags:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\d_" + cCodeMittags + "_S.png").
      OtxtMittags:cSCREEN-VALUE = cTempMittags + " °C".
      
      OimgAbends:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\n_" + cCodeAbends + "_S.png").
      OtxtAbends:cSCREEN-VALUE = cTempAbends + " °C".
      
      OimgNachts:mLoad-Image("D:\dev\of1\MyApp\of1\img\wetter\n_" + cCodeNachts + "_S.png").
      OtxtNachts:cSCREEN-VALUE = cTempNachts + " °C".

      RETURN.
    END.
  END METHOD.


  METHOD PUBLIC OVERRIDE VOID Choose_btArtikel(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    
  END METHOD.
   
  METHOD PUBLIC OVERRIDE VOID Choose_btKunde(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
     
  END METHOD.
  

  METHOD PUBLIC OVERRIDE VOID Choose_Linechart_Umsatzentwicklung(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    MESSAGE oParam:cVal("EVENT-NAME")
      VIEW-AS ALERT-BOX.
  END METHOD.
  
 METHOD PUBLIC OVERRIDE VOID Choose_PieChart_Artikelumsatz(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData AS CHARACTER NO-UNDO.
    DEFINE VARIABLE oParser    AS Progress.Json.ObjectModel.ObjectModelParser NO-UNDO.
    DEFINE VARIABLE oJsonObject AS Progress.Json.ObjectModel.JsonObject NO-UNDO.
    
    cEventName = oParam:cVal("EVENT-NAME").
    
    IF cEventName = "seriesClick" THEN DO:
      cEventData = oParam:cVal("EVENT-DATA").
      IF cEventData <> "" AND cEventData <> ? THEN DO:
        oParser = NEW Progress.Json.ObjectModel.ObjectModelParser().
        oJsonObject = CAST(oParser:Parse(cEventData), Progress.Json.ObjectModel.JsonObject).
        
        IF oJsonObject:Has("category") THEN DO:
          cCurrentParentRegion = TRIM(oJsonObject:GetCharacter("category")).
          IF INDEX(cCurrentParentRegion, " - ") > 0 THEN
            cCurrentParentRegion = TRIM(SUBSTRING(cCurrentParentRegion, 1, INDEX(cCurrentParentRegion, " - ") - 1)).

          mFillRegionenUmsatzChart().
          mFillUmsatzentwicklungLineChart().
          /* 🌟 Synchronize Branch Chart with the selected Region 🌟 */
          ASSIGN 
            cCurrentRegion    = cCurrentParentRegion
            cCurrentBranch    = ""
            cCurrentBranchKey = "".
          
          /* 🌟 Refresh data associated with the new region selection 🌟 */
          mFillTopKundenABCChart().
          
          oPiechart_branchen:batchOptions().
          THIS-OBJECT:mFillBranchenChart().
          oPiechart_branchen:cLABEL = "Branchenumsatz f. Region " + cCurrentRegion.
          oPiechart_branchen:submitOptions().

          THIS-OBJECT:mUpdateBackVisibility ().
        END.
        DELETE OBJECT oParser NO-ERROR.
      END.
    END.
  END METHOD.
  
METHOD PUBLIC OVERRIDE VOID Choose_btBackRegion(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE BUFFER b_Up FOR IA_Statistik.
    DEFINE VARIABLE cNewParent AS CHARACTER INITIAL "".
/* ================================================================= */
/* المستوى 0: الرجوع من تفاصيل العميل                                */
/* ================================================================= */
IF cCurrentKundenNr <> "" THEN DO:
    ASSIGN
        cCurrentKundenNr   = ""
        cCurrentKundenName = "".

    THIS-OBJECT:mFillUmsatzentwicklungLineChart().
    THIS-OBJECT:mUpdateBackVisibility().
    RETURN.
END.
    /* ================================================================= */
    /* المستوى 1: الرجوع من Teilgruppen إلى Hauptbranchen                */
    /* ================================================================= */
    IF cCurrentBranch <> "" THEN DO:
        ASSIGN 
            cCurrentBranch    = ""
            cCurrentBranchKey = "".

        /* تحديث مخطط الفروع */
        oPiechart_branchen:batchOptions().
        THIS-OBJECT:mFillBranchenChart().
        oPiechart_branchen:cLABEL = (IF cCurrentRegion = ""
            THEN "Branchenumsatz - Gesamt"
            ELSE "Branchenumsatz f. Region " + cCurrentRegion).
        oPiechart_branchen:submitOptions().

        /* تحديث Top 10 بدون فلتر فرع */
        THIS-OBJECT:mFillTopKundenABCChart().

        /* تحديث مخطط الأرباح بدون فلتر فرع */
        THIS-OBJECT:mFillUmsatzentwicklungLineChart().

        THIS-OBJECT:mUpdateBackVisibility().
        RETURN.
    END.

    /* ================================================================= */
    /* المستوى 2: الرجوع من منطقة فرعية إلى المنطقة الأب                 */
    /* ================================================================= */
    IF cCurrentParentRegion = "" THEN RETURN.

    /* البحث عن أقرب أب أعلى */
    FOR EACH b_Up NO-LOCK 
        WHERE b_Up.Firma   = "100"
          AND b_Up.AuswArt = "070"
          AND b_Up.Jahr    = mGetSelectedYear()
          AND cCurrentParentRegion BEGINS b_Up.Schluessel_1
          AND LENGTH(b_Up.Schluessel_1) < LENGTH(cCurrentParentRegion)
        BY LENGTH(b_Up.Schluessel_1) DESCENDING: 
        cNewParent = b_Up.Schluessel_1.
        LEAVE. 
    END.

    /* تحديث كل المتغيرات المرتبطة بالمنطقة والفرع معاً */
    ASSIGN
        cCurrentParentRegion = cNewParent
        cCurrentRegion       = cNewParent
        cCurrentBranch       = ""
        cCurrentBranchKey    = "".

    /* تحديث جميع المخططات بالترتيب الصحيح */
    mFillRegionenUmsatzChart().

    oPiechart_branchen:batchOptions().
    THIS-OBJECT:mFillBranchenChart().
    IF cCurrentRegion = "" THEN
        oPiechart_branchen:cLABEL = "Branchenumsatz - Gesamt".
    ELSE
        oPiechart_branchen:cLABEL = "Branchenumsatz f. Region " + cCurrentRegion.
    oPiechart_branchen:submitOptions().

    THIS-OBJECT:mFillTopKundenABCChart().
    THIS-OBJECT:mFillUmsatzentwicklungLineChart().
    THIS-OBJECT:mUpdateBackVisibility().

END METHOD.
  
  
  METHOD PUBLIC VOID mFillBranchenChart():
    /* Top-Level: Hauptbranchen (AuswArt=050, Periodentyp=2) */
    DEFINE VARIABLE oStatistikBE2 AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.
    DEFINE VARIABLE hData         AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer       AS HANDLE NO-UNDO.

    oPiechart_branchen:removeAllSeries().

    oStatistikBE2 = NEW proalpha.entities.be-ia_statistik().
    oStatistikBE2:GetTopKundenUmsatz(mGetSelectedYear(), cCurrentRegion, cCurrentBranchKey, OUTPUT hData).

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE"
                THEN hData:DEFAULT-BUFFER-HANDLE
                ELSE hData.
      oPiechart_branchen:addPieSeries(hBuffer, "cFullName", "dValue").
    END.

    DELETE OBJECT oStatistikBE2 NO-ERROR.
  END METHOD.

  METHOD PUBLIC VOID mFillTeilgruppenChart(cBrancheKey AS CHARACTER, cBrancheName AS CHARACTER):
    /* Drill-down: Teilgruppen der gewaehlten Hauptbranche */
    DEFINE VARIABLE oStatistikBE2 AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.
    DEFINE VARIABLE hData         AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer       AS HANDLE NO-UNDO.

    oPiechart_branchen:removeAllSeries().

    oStatistikBE2 = NEW proalpha.entities.be-ia_statistik().
    oStatistikBE2:GetTeilgruppenUmsatz(mGetSelectedYear(), cBrancheKey, cCurrentRegion, OUTPUT hData).

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE"
                THEN hData:DEFAULT-BUFFER-HANDLE
                ELSE hData.
      oPiechart_branchen:addPieSeries(hBuffer, "cFullName", "dValue").
    END.

    oPiechart_branchen:batchOptions().
    oPiechart_branchen:cLABEL = "Teilgruppen: " + cBrancheName + " (" + STRING(mGetSelectedYear()) + ")".
    oPiechart_branchen:submitOptions().

    DELETE OBJECT oStatistikBE2 NO-ERROR.
  END METHOD.

  METHOD PUBLIC VOID mFillTopKundenABCChart():
    DEFINE VARIABLE oStatistikBE2 AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.
    DEFINE VARIABLE hData         AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer       AS HANDLE NO-UNDO.
    DEFINE VARIABLE hQuery        AS HANDLE NO-UNDO.
    DEFINE VARIABLE cCatList      AS CHARACTER NO-UNDO INITIAL "".

    oBarchart_ABC:removeAllSeries().

    oStatistikBE2 = NEW proalpha.entities.be-ia_statistik().
    oStatistikBE2:GetTop10Kunden(mGetSelectedYear(), cCurrentRegion, cCurrentBranchKey, OUTPUT hData).

    oBarchart_ABC:batchOptions().
    IF cCurrentRegion <> "" AND cCurrentBranch <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (" + cCurrentRegion + " / " + cCurrentBranch + ")".
    ELSE IF cCurrentRegion <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Region: " + cCurrentRegion + ")".
    ELSE IF cCurrentBranch <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Branche: " + cCurrentBranch + ")".
    ELSE
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Gesamt)".
    oBarchart_ABC:submitOptions().

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE"
                THEN hData:DEFAULT-BUFFER-HANDLE
                ELSE hData.
      
      /* استخراج قائمة الأسماء وتمريرها لمحور Category باستخدام Dynamic Query */
      cCatList = "".
      CREATE QUERY hQuery.
      hQuery:SET-BUFFERS(hBuffer).
      hQuery:QUERY-PREPARE("FOR EACH " + hBuffer:NAME + " BY iOrder").
      hQuery:QUERY-OPEN().
      hQuery:GET-FIRST() NO-ERROR.
      DO WHILE NOT hQuery:QUERY-OFF-END:
          cCatList = cCatList + (IF cCatList = "" THEN "" ELSE ",") + REPLACE(hBuffer::cFullName, ",", " ").
          hQuery:GET-NEXT() NO-ERROR.
      END.
      hQuery:QUERY-CLOSE().
      DELETE OBJECT hQuery NO-ERROR.
      
      oBarchart_ABC:setCategoryAxis(cCatList, ",").
      oBarchart_ABC:addSeries("Umsatz", hBuffer).
    END.

    DELETE OBJECT oStatistikBE2 NO-ERROR.
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID Choose_Piechart_branchen(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE VARIABLE cEventName  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE oParser     AS Progress.Json.ObjectModel.ObjectModelParser NO-UNDO.
    DEFINE VARIABLE oJsonObject AS Progress.Json.ObjectModel.JsonObject NO-UNDO.
    DEFINE VARIABLE cCategory   AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cBrancheKey AS CHARACTER NO-UNDO.

    /* Nur auf seriesClick reagieren */
    cEventName = oParam:cVal("EVENT-NAME").
    IF cEventName <> "seriesClick" THEN RETURN.

    cEventData = oParam:cVal("EVENT-DATA").
    IF cEventData = "" OR cEventData = ? THEN RETURN.

    oParser = NEW Progress.Json.ObjectModel.ObjectModelParser().
    oJsonObject = CAST(oParser:Parse(cEventData), Progress.Json.ObjectModel.JsonObject).

    IF NOT oJsonObject:Has("category") THEN DO:
      DELETE OBJECT oParser NO-ERROR.
      RETURN.
    END.

    cCategory = TRIM(oJsonObject:GetCharacter("category")).
    
    /* 🌟 Use the Key directly from the backend data! 🌟 */
    IF oJsonObject:Has("cKey") THEN
        cBrancheKey = TRIM(oJsonObject:GetCharacter("cKey")).
    
    DELETE OBJECT oParser NO-ERROR.

    /* Fallback lookup (only if cKey is missing for some reason) */
    IF cBrancheKey = "" OR cBrancheKey = ? THEN DO:
        FOR EACH S_BrancheSpr NO-LOCK
          WHERE S_BrancheSpr.Bezeichnung = cCategory:
          cBrancheKey = TRIM(S_BrancheSpr.Branche).
          LEAVE.
        END.
    END.

    IF cBrancheKey = "" THEN RETURN.   /* Keine passende Branche gefunden */

    ASSIGN
      cCurrentBranch    = cCategory
      cCurrentBranchKey = cBrancheKey.

    /* 🌟 Also update Top 10 Customers Chart 🌟 */
    THIS-OBJECT:mFillTopKundenABCChart().
THIS-OBJECT:mFillUmsatzentwicklungLineChart().

    mFillTeilgruppenChart(cBrancheKey, cCategory).

    THIS-OBJECT:mUpdateBackVisibility().
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID AfterInit_Piechart_branchen(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oPiechart_branchen:batchOptions(). 
    
    ASSIGN
      oPiechart_branchen:cLABEL                       = "Branchenumsatz"
      oPiechart_branchen:cTOOLTIP-TEMPLATE            = "#= category #: #= kendo.toString(value, 'n0')# EUR"
      oPiechart_branchen:lLEGEND-VISIBLE              = TRUE  
      oPiechart_branchen:lTOOLTIP-VISIBLE             = TRUE
      oPiechart_branchen:cCHART-GRADIENT              = "none"
      oPiechart_branchen:lSERIES-LABELS-VISIBLE       = TRUE
      oPiechart_branchen:lCATEGORYAXIS-LABEL-VISIBLE  = FALSE
      oPiechart_branchen:lCATEGORYAXIS-MAJORTICKS-VISIBLE = FALSE
      oPiechart_branchen:lCATEGORYAXIS-MAJORGRIDLINES-VISIBLE = FALSE
      oPiechart_branchen:cVALUEAXIS-TITLE-TEXT        = ""
      oPiechart_branchen:cCATEGORYAXIS-TITLE-TEXT     = ""
      oPiechart_branchen:cSERIES-TYPE                 = "pie".

    /* 🌟 تحميل البيانات داخل الـ batch حتى يُدمج كل شيء في setOptions واحد */
    /* هذا ضروري لأن Kendo Pie Chart يحتاج series + categoryAxis معاً */
    THIS-OBJECT:mFillBranchenChart().

    /* 🌟 الآن نُرسل الـ batch الكامل (خصائص + بيانات + categories) مرة واحدة */
    oPiechart_branchen:submitOptions().

    THIS-OBJECT:mUpdateBackVisibility().
  END METHOD.
  
  
  METHOD PUBLIC OVERRIDE VOID Key-Pressed_fi_iJahr(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    IF oParam:cVal("label") = "ENTER" THEN DO:
      iJahrAktuell = INTEGER(ofi_iJahr:cSCREEN-VALUE) NO-ERROR.
      IF iJahrAktuell = 0 THEN iJahrAktuell = YEAR(TODAY).
      iJahrVorher  = iJahrAktuell - 1.

      /* Dashboard aktualisieren */
      mFillRegionenUmsatzChart().
      mFillUmsatzentwicklungLineChart().
      mFillTopKundenABCChart().
      
      IF cCurrentBranchKey <> "" THEN DO:
        mFillTeilgruppenChart(cCurrentBranchKey, cCurrentBranch).
      END.
      ELSE DO:
        oPiechart_branchen:batchOptions().
        mFillBranchenChart().
        IF cCurrentRegion = "" THEN
          oPiechart_branchen:cLABEL = "Branchenumsatz - Gesamt".
        ELSE
          oPiechart_branchen:cLABEL = "Branchenumsatz f. Region " + cCurrentRegion.
        oPiechart_branchen:submitOptions().
      END.
    END.
  END METHOD.
  
METHOD PUBLIC OVERRIDE VOID Choose_Barchart_ABC(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
 DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cCategory  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cKundeNr   AS CHARACTER NO-UNDO.
    DEFINE VARIABLE iCatStart  AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iCatEnd    AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iStart     AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iEnd       AS INTEGER   NO-UNDO.

    cEventName = oParam:cVal("EVENT-NAME").
    IF cEventName <> "seriesClick" THEN RETURN.

    cEventData = oParam:cVal("EVENT-DATA").
    IF cEventData = "" OR cEventData = ? THEN RETURN.

    /* البحث عن 'category':' */
    iCatStart = INDEX(cEventData, "'category':'").
    IF iCatStart > 0 THEN DO:
        iCatStart = iCatStart + 13. /* طول 'category':' = 13 حرف */
        /* نهاية القيمة = ','  أي فاصلة بعد علامة اقتباس */
        iCatEnd = INDEX(cEventData, "','", iCatStart).
        IF iCatEnd = 0 THEN
            iCatEnd = INDEX(cEventData, "'", iCatStart).
    END.
    ELSE DO:
        /* محاولة بعلامات تنصيص مزدوجة */
        iCatStart = INDEX(cEventData, '"category":"').
        IF iCatStart > 0 THEN DO:
            iCatStart = iCatStart + 13.
            iCatEnd = INDEX(cEventData, '","', iCatStart).
            IF iCatEnd = 0 THEN
                iCatEnd = INDEX(cEventData, '"', iCatStart).
        END.
    END.

    IF iCatStart = 0 OR iCatEnd = 0 THEN RETURN.

    cCategory = SUBSTRING(cEventData, iCatStart, iCatEnd - iCatStart).

    /* استخراج رقم العميل من بين القوسين */
    iStart = INDEX(cCategory, "(").
    iEnd   = INDEX(cCategory, ")").

    IF iStart > 0 AND iEnd > iStart THEN
        cKundeNr = SUBSTRING(cCategory, iStart + 1, iEnd - iStart - 1).
    ELSE
        RETURN.

    ASSIGN
        cCurrentKundenNr   = TRIM(cKundeNr)
        cCurrentKundenName = TRIM(SUBSTRING(cCategory, 1, iStart - 1)).

    THIS-OBJECT:mFillUmsatzentwicklungLineChart().
    THIS-OBJECT:mUpdateBackVisibility().

END METHOD.

METHOD PUBLIC OVERRIDE VOID Key-Pressed_fi_iKunde(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE VARIABLE cEventName  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cSearchTerm AS CHARACTER NO-UNDO.
    DEFINE VARIABLE iKundeNr    AS INTEGER   NO-UNDO.
    DEFINE VARIABLE cName       AS CHARACTER NO-UNDO.
    DEFINE VARIABLE hData       AS HANDLE    NO-UNDO.
    DEFINE VARIABLE lFound      AS LOGICAL   NO-UNDO INITIAL FALSE.

    IF oParam:cVal("label") <> "ENTER" THEN RETURN.

    cSearchTerm = TRIM(ofi_iKunde:cSCREEN-VALUE).
    IF cSearchTerm = "" OR cSearchTerm = ? THEN DO:
        /* حقل فارغ = العودة لعرض Top 10 */
        ASSIGN
            cCurrentKundenNr   = ""
            cCurrentKundenName = "".
        THIS-OBJECT:mFillTopKundenABCChart().
        THIS-OBJECT:mFillUmsatzentwicklungLineChart().
        THIS-OBJECT:mUpdateBackVisibility().
        RETURN.
    END.

    /* محاولة 1: البحث بالرقم */
    iKundeNr = INTEGER(cSearchTerm) NO-ERROR.
    IF iKundeNr <> 0 AND iKundeNr <> ? THEN DO:
        FIND FIRST S_Kunde NO-LOCK
            WHERE S_Kunde.Firma = "100"
              AND S_Kunde.Kunde = iKundeNr NO-ERROR.
        IF AVAILABLE S_Kunde THEN lFound = TRUE.
    END.

    /* محاولة 2: البحث بالاسم */
    IF NOT lFound THEN DO:
        FIND FIRST S_Adresse NO-LOCK
            WHERE S_Adresse.Firma = "100"
              AND S_Adresse.Name1 MATCHES ("*" + cSearchTerm + "*") NO-ERROR.
        IF AVAILABLE S_Adresse THEN DO:
            FIND FIRST S_Kunde NO-LOCK
                WHERE S_Kunde.Firma    = "100"
                  AND S_Kunde.AdressNr = S_Adresse.AdressNr NO-ERROR.
            IF AVAILABLE S_Kunde THEN DO:
                iKundeNr = S_Kunde.Kunde.
                lFound = TRUE.
            END.
        END.
    END.

    IF NOT lFound THEN DO:
        MESSAGE "Kunde '" + cSearchTerm + "' nicht gefunden!"
            VIEW-AS ALERT-BOX WARNING.
        RETURN.
    END.

    /* جلب اسم العميل */
    cName = STRING(iKundeNr).
    FIND FIRST S_Adresse NO-LOCK
        WHERE S_Adresse.Firma    = S_Kunde.Firma
          AND S_Adresse.AdressNr = S_Kunde.AdressNr NO-ERROR.
    IF AVAILABLE S_Adresse THEN
        cName = TRIM(S_Adresse.Name1).

    /* تحديث الحالة */
    ASSIGN
        cCurrentKundenNr   = STRING(iKundeNr)
        cCurrentKundenName = cName.

    /* عرض العميل الواحد في BarChart */
        IF NOT VALID-OBJECT(oStatistikBE) THEN
            oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    oStatistikBE:GetSingleKundeUmsatz(
        mGetSelectedYear(),
        cCurrentParentRegion,
        iKundeNr,
        OUTPUT hData).

    IF VALID-HANDLE(hData) THEN DO:
        oBarchart_ABC:removeAllSeries().
        oBarchart_ABC:batchOptions().

        DEFINE VARIABLE hBuffer AS HANDLE NO-UNDO.
        hBuffer = IF hData:TYPE = "TEMP-TABLE"
                  THEN hData:DEFAULT-BUFFER-HANDLE
                  ELSE hData.

        /* تحديث محور الفئات CategoryAxis ليعرض اسم العميل الواحد فقط */
        oBarchart_ABC:setCategoryAxis(cName, ",").
        oBarchart_ABC:addSeries("Umsatz", hBuffer).
        oBarchart_ABC:cLabel = "Kunde: " + cName + " (" + STRING(iKundeNr) + ")".
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = oBarchart_ABC:cLabel.
        oBarchart_ABC:submitOptions().
    END.

    /* تحديث مخطط الأرباح */
    THIS-OBJECT:mFillUmsatzentwicklungLineChart().
    THIS-OBJECT:mUpdateBackVisibility().

END METHOD.

END CLASS.
