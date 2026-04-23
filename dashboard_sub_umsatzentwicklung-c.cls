@OF-1 FILE(/*----------------------------------------------------------*/
ClassName    = "dashboard_sub_umsatzentwicklung",
Package      = "proalpha.screens",
UserName     = "IAP",
CreationDate = "23/04/26",
Remarks      = "Revenue trend chart subscreen."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.browse.*.
USING of1.cclasses.components.docking.*.
USING of1.cclasses.components.desktop.c-desktop.

CLASS proalpha.screens.dashboard_sub_umsatzentwicklung-c INHERITS proalpha.screens.dashboard_sub_umsatzentwicklung-c-g:
  
  DEFINE VARIABLE oStatistikBE AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.

  CONSTRUCTOR dashboard_sub_umsatzentwicklung-c (oParObject AS CLASS c-screen):
    SUPER(oParObject).
  END CONSTRUCTOR.
  
  METHOD PRIVATE proalpha.screens.dashboard2-c mGetDashboard():
    RETURN CAST(THIS-OBJECT:oScreenObj, proalpha.screens.dashboard2-c).
  END METHOD.

  METHOD PUBLIC VOID mRefreshData():
    DEFINE VARIABLE hLineDataCurr AS HANDLE    NO-UNDO.
    DEFINE VARIABLE hLineDataPrev AS HANDLE    NO-UNDO.
    DEFINE VARIABLE hBufferCurr   AS HANDLE    NO-UNDO.
    DEFINE VARIABLE hBufferPrev   AS HANDLE    NO-UNDO.
    DEFINE VARIABLE cLabelSuffix  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE oDash         AS proalpha.screens.dashboard2-c NO-UNDO.

    oDash = mGetDashboard().
    oLinechart_Umsatzentwicklung:removeAllSeries().

    IF NOT VALID-OBJECT(oStatistikBE) THEN
      oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    /* Fetch current year data */
    IF oDash:cCurrentKundenNr <> "" THEN
      oStatistikBE:GetUmsatzEntwicklungByKunde(oDash:iJahrAktuell, oDash:cMonatsListe, oDash:cCurrentRegion, oDash:cCurrentKundenNr, OUTPUT hLineDataCurr).
    ELSE IF oDash:cCurrentBranchKey <> "" THEN
      oStatistikBE:GetUmsatzEntwicklungByBranche(oDash:iJahrAktuell, oDash:cMonatsListe, oDash:cCurrentRegion, oDash:cCurrentBranchKey, OUTPUT hLineDataCurr).
    ELSE
      oStatistikBE:GetUmsatzEntwicklung(oDash:iJahrAktuell, oDash:cMonatsListe, oDash:cCurrentRegion, OUTPUT hLineDataCurr).

    IF VALID-HANDLE(hLineDataCurr) THEN DO:
      hBufferCurr = IF hLineDataCurr:TYPE = "TEMP-TABLE" THEN hLineDataCurr:DEFAULT-BUFFER-HANDLE ELSE hLineDataCurr.
      oLinechart_Umsatzentwicklung:addSeries("Umsatz " + STRING(oDash:iJahrAktuell), hBufferCurr).
    END.

    /* Fetch previous year data */
    IF oDash:cCurrentKundenNr <> "" THEN
      oStatistikBE:GetUmsatzEntwicklungByKunde(oDash:iJahrVorher, oDash:cMonatsListe, oDash:cCurrentRegion, oDash:cCurrentKundenNr, OUTPUT hLineDataPrev).
    ELSE IF oDash:cCurrentBranchKey <> "" THEN
      oStatistikBE:GetUmsatzEntwicklungByBranche(oDash:iJahrVorher, oDash:cMonatsListe, oDash:cCurrentRegion, oDash:cCurrentBranchKey, OUTPUT hLineDataPrev).
    ELSE
      oStatistikBE:GetUmsatzEntwicklung(oDash:iJahrVorher, oDash:cMonatsListe, oDash:cCurrentRegion, OUTPUT hLineDataPrev).

    IF VALID-HANDLE(hLineDataPrev) THEN DO:
      hBufferPrev = IF hLineDataPrev:TYPE = "TEMP-TABLE" THEN hLineDataPrev:DEFAULT-BUFFER-HANDLE ELSE hLineDataPrev.
      oLinechart_Umsatzentwicklung:addSeries("Umsatz " + STRING(oDash:iJahrVorher), hBufferPrev).
    END.

    /* Update title */
    cLabelSuffix = "".
    IF oDash:cCurrentKundenNr <> "" THEN cLabelSuffix = " Kunde: " + oDash:cCurrentKundenName.
    IF oDash:cCurrentRegion <> "" THEN cLabelSuffix = cLabelSuffix + " Region: " + oDash:cCurrentRegion.
    IF oDash:cCurrentBranch <> "" AND oDash:cCurrentKundenNr = "" THEN cLabelSuffix = cLabelSuffix + " Branche: " + oDash:cCurrentBranch.
    IF cLabelSuffix = "" THEN cLabelSuffix = " (Gesamt)".

    oLinechart_Umsatzentwicklung:cLabel = "Umsatzentwicklung " + STRING(oDash:iJahrVorher) + " vs " + STRING(oDash:iJahrAktuell) + cLabelSuffix.
    oLinechart_Umsatzentwicklung:submitOptions().
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID AfterInit_Linechart_Umsatzentwicklung(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oLinechart_Umsatzentwicklung:batchOptions().
    ASSIGN
      oLinechart_Umsatzentwicklung:cTOOLTIP-TEMPLATE           = "#= series.name #: #= category # - #= kendo.toString(value, 'n2')# EUR"      
      oLinechart_Umsatzentwicklung:lLEGEND-VISIBLE             = TRUE
      oLinechart_Umsatzentwicklung:lTOOLTIP-VISIBLE            = TRUE
      oLinechart_Umsatzentwicklung:cCHART-GRADIENT             = "none"
      oLinechart_Umsatzentwicklung:cVALUEAXIS-TITLE-TEXT       = "Umsatz in EUR" 
      oLinechart_Umsatzentwicklung:lCATEGORYAXIS-LABEL-VISIBLE = TRUE.
    oLinechart_Umsatzentwicklung:submitOptions().
    oLinechart_Umsatzentwicklung:setCategoryAxis(mGetDashboard():cMonatsListe, ",").
    mRefreshData().
  END METHOD.
  
END CLASS.
