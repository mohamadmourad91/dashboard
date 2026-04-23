@OF-1 FILE(/*----------------------------------------------------------*/
ClassName    = "dashboard_sub_region",
Package      = "proalpha.screens",
UserName     = "IAP",
CreationDate = "22/04/26",
Remarks      = "Region revenue chart subscreen."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.browse.*.
USING of1.cclasses.components.docking.*.
USING of1.cclasses.components.desktop.c-desktop.

CLASS proalpha.screens.dashboard_sub_region-c INHERITS proalpha.screens.dashboard_sub_region-c-g:
  
  DEFINE VARIABLE oStatistikBE AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.

  CONSTRUCTOR dashboard_sub_region-c (oParObject AS CLASS c-screen):
    SUPER(oParObject).
  END CONSTRUCTOR.
  
  METHOD PRIVATE proalpha.screens.dashboard2-c mGetDashboard():
    RETURN CAST(THIS-OBJECT:oScreenObj, proalpha.screens.dashboard2-c).
  END METHOD.

  METHOD PUBLIC VOID mRefreshData():
    DEFINE VARIABLE hData   AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer AS HANDLE NO-UNDO.
    DEFINE VARIABLE oDash   AS proalpha.screens.dashboard2-c NO-UNDO.

    oDash = mGetDashboard().
    oPiechart_Artikelumsatz:removeAllSeries(). 

    IF NOT VALID-OBJECT(oStatistikBE) THEN
      oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    oStatistikBE:GetRegionenUmsatz(oDash:iJahrAktuell, OUTPUT hData, oDash:cCurrentParentRegion).

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE" THEN hData:DEFAULT-BUFFER-HANDLE ELSE hData.
      oPiechart_Artikelumsatz:addSeries("Umsatz", hBuffer).
        
      IF oDash:cCurrentParentRegion = "" THEN
        oPiechart_Artikelumsatz:cLABEL = "Umsatz nach Region (" + STRING(oDash:iJahrAktuell) + ") - Hauptregionen".
      ELSE
        oPiechart_Artikelumsatz:cLABEL = "Umsatz für: " + oDash:cCurrentParentRegion + " (" + STRING(oDash:iJahrAktuell) + ")".
            
      oPiechart_Artikelumsatz:submitOptions().
    END.
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID AfterInit_PieChart_Artikelumsatz(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oPiechart_Artikelumsatz:batchOptions().
    ASSIGN
      oPiechart_Artikelumsatz:cTOOLTIP-TEMPLATE      = "#= dataItem.category#: #= dataItem.value# EUR"  
      oPiechart_Artikelumsatz:lLEGEND-VISIBLE        = TRUE                                                    
      oPiechart_Artikelumsatz:lTOOLTIP-VISIBLE       = TRUE                                                    
      oPiechart_Artikelumsatz:cCHART-GRADIENT        = "none"                                           
      oPiechart_Artikelumsatz:lSERIES-LABELS-VISIBLE = TRUE.
      
    oPiechart_Artikelumsatz:submitOptions().
    mRefreshData().
  END METHOD.
  
  METHOD PUBLIC OVERRIDE VOID Choose_PieChart_Artikelumsatz(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    DEFINE VARIABLE cEventName  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE oParser     AS Progress.Json.ObjectModel.ObjectModelParser NO-UNDO.
    DEFINE VARIABLE oJsonObject AS Progress.Json.ObjectModel.JsonObject NO-UNDO.
    DEFINE VARIABLE oDash       AS proalpha.screens.dashboard2-c NO-UNDO.
    
    cEventName = oParam:cVal("EVENT-NAME").
    IF cEventName <> "seriesClick" THEN RETURN.

    cEventData = oParam:cVal("EVENT-DATA").
    IF cEventData = "" OR cEventData = ? THEN RETURN.

    oDash = mGetDashboard().
    oParser = NEW Progress.Json.ObjectModel.ObjectModelParser().
    oJsonObject = CAST(oParser:Parse(cEventData), Progress.Json.ObjectModel.JsonObject).
    
    IF oJsonObject:Has("category") THEN DO:
      oDash:cCurrentParentRegion = TRIM(oJsonObject:GetCharacter("category")).
      IF INDEX(oDash:cCurrentParentRegion, " - ") > 0 THEN
        oDash:cCurrentParentRegion = TRIM(SUBSTRING(oDash:cCurrentParentRegion, 1, INDEX(oDash:cCurrentParentRegion, " - ") - 1)).

      oDash:cCurrentRegion    = oDash:cCurrentParentRegion.
      oDash:cCurrentBranch    = "".
      oDash:cCurrentBranchKey = "".
      
      oDash:mRefreshAllSubscreens().
    END.
    DELETE OBJECT oParser NO-ERROR.
  END METHOD.
  
END CLASS.
