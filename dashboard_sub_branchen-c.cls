@OF-1 FILE(/*----------------------------------------------------------*/
ClassName    = "dashboard_sub_branchen",
Package      = "proalpha.screens",
UserName     = "IAP",
CreationDate = "22/04/26",
Remarks      = "Industry revenue chart subscreen."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.browse.*.
USING of1.cclasses.components.docking.*.
USING of1.cclasses.components.desktop.c-desktop.

CLASS proalpha.screens.dashboard_sub_branchen-c INHERITS proalpha.screens.dashboard_sub_branchen-c-g:
  
  DEFINE VARIABLE oStatistikBE AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.

  CONSTRUCTOR dashboard_sub_branchen-c (oParObject AS CLASS c-subscreen):
    SUPER(oParObject).
  END CONSTRUCTOR.
  
  METHOD PRIVATE proalpha.screens.dashboard2-c mGetDashboard():
    RETURN CAST(THIS-OBJECT:oScreenObj, proalpha.screens.dashboard2-c).
  END METHOD.

  METHOD PUBLIC VOID mRefreshData():
    DEFINE VARIABLE hData         AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer       AS HANDLE NO-UNDO.
    DEFINE VARIABLE oDash         AS proalpha.screens.dashboard2-c NO-UNDO.

    oDash = mGetDashboard().
    oPiechart_branchen:removeAllSeries().

    IF NOT VALID-OBJECT(oStatistikBE) THEN
      oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    /* Check if we are in drill-down (Teilgruppen) or main branches */
    IF oDash:cCurrentBranchKey <> "" THEN DO:
        oStatistikBE:GetTeilgruppenUmsatz(oDash:iJahrAktuell, oDash:cCurrentBranchKey, oDash:cCurrentRegion, OUTPUT hData).
        oPiechart_branchen:cLABEL = "Teilgruppen: " + oDash:cCurrentBranch + " (" + STRING(oDash:iJahrAktuell) + ")".
    END.
    ELSE DO:
        oStatistikBE:GetTopKundenUmsatz(oDash:iJahrAktuell, oDash:cCurrentRegion, "", OUTPUT hData).
        IF oDash:cCurrentRegion = "" THEN
            oPiechart_branchen:cLABEL = "Branchenumsatz - Gesamt".
        ELSE
            oPiechart_branchen:cLABEL = "Branchenumsatz f. Region " + oDash:cCurrentRegion.
    END.

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE" THEN hData:DEFAULT-BUFFER-HANDLE ELSE hData.
      oPiechart_branchen:addPieSeries(hBuffer, "cFullName", "dValue").
    END.
    oPiechart_branchen:submitOptions().
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID AfterInit_Piechart_branchen(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oPiechart_branchen:batchOptions(). 
    ASSIGN
      oPiechart_branchen:cTOOLTIP-TEMPLATE            = "#= category #: #= kendo.toString(value, 'n0')# EUR"
      oPiechart_branchen:lLEGEND-VISIBLE              = TRUE  
      oPiechart_branchen:lTOOLTIP-VISIBLE             = TRUE
      oPiechart_branchen:cCHART-GRADIENT              = "none"
      oPiechart_branchen:lSERIES-LABELS-VISIBLE       = TRUE.
    oPiechart_branchen:submitOptions().
    mRefreshData().
  END METHOD.
  
  METHOD PUBLIC OVERRIDE VOID Choose_Piechart_branchen(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE VARIABLE cEventName  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE oParser     AS Progress.Json.ObjectModel.ObjectModelParser NO-UNDO.
    DEFINE VARIABLE oJsonObject AS Progress.Json.ObjectModel.JsonObject NO-UNDO.
    DEFINE VARIABLE oDash       AS proalpha.screens.dashboard2-c NO-UNDO.
    DEFINE VARIABLE cCategory   AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cBrancheKey AS CHARACTER NO-UNDO.

    cEventName = oParam:cVal("EVENT-NAME").
    IF cEventName <> "seriesClick" THEN RETURN.

    cEventData = oParam:cVal("EVENT-DATA").
    IF cEventData = "" OR cEventData = ? THEN RETURN.

    oDash = mGetDashboard().
    oParser = NEW Progress.Json.ObjectModel.ObjectModelParser().
    oJsonObject = CAST(oParser:Parse(cEventData), Progress.Json.ObjectModel.JsonObject).

    IF oJsonObject:Has("category") THEN DO:
        cCategory = TRIM(oJsonObject:GetCharacter("category")).
        IF oJsonObject:Has("cKey") THEN
            cBrancheKey = TRIM(oJsonObject:GetCharacter("cKey")).
        
        /* Update parent state */
        oDash:cCurrentBranch    = cCategory.
        oDash:cCurrentBranchKey = cBrancheKey.

        /* Refresh all */
        oDash:mRefreshAllSubscreens().
    END.
    DELETE OBJECT oParser NO-ERROR.
  END METHOD.
  
END CLASS.
