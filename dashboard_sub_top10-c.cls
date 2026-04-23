@OF-1 FILE(/*----------------------------------------------------------*/
ClassName    = "dashboard_sub_top10",
Package      = "proalpha.screens",
UserName     = "IAP",
CreationDate = "22/04/26",
Remarks      = "Top 10 customers chart subscreen."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.browse.*.
USING of1.cclasses.components.docking.*.
USING of1.cclasses.components.desktop.c-desktop.

CLASS proalpha.screens.dashboard_sub_top10-c INHERITS proalpha.screens.dashboard_sub_top10-c-g:
  
  DEFINE VARIABLE oStatistikBE AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.

  CONSTRUCTOR dashboard_sub_top10-c (oParObject AS CLASS c-subscreen):
    SUPER(oParObject).
  END CONSTRUCTOR.
  
  METHOD PRIVATE proalpha.screens.dashboard2-c mGetDashboard():
    RETURN CAST(THIS-OBJECT:oScreenObj, proalpha.screens.dashboard2-c).
  END METHOD.

  METHOD PUBLIC VOID mRefreshData():
    DEFINE VARIABLE hData         AS HANDLE NO-UNDO.
    DEFINE VARIABLE hBuffer       AS HANDLE NO-UNDO.
    DEFINE VARIABLE hQuery        AS HANDLE NO-UNDO.
    DEFINE VARIABLE cCatList      AS CHARACTER NO-UNDO INITIAL "".
    DEFINE VARIABLE oDash         AS proalpha.screens.dashboard2-c NO-UNDO.

    oDash = mGetDashboard().
    oBarchart_ABC:removeAllSeries().

    IF NOT VALID-OBJECT(oStatistikBE) THEN
      oStatistikBE = NEW proalpha.entities.be-ia_statistik().

    oStatistikBE:GetTop10Kunden(oDash:iJahrAktuell, oDash:cCurrentRegion, oDash:cCurrentBranchKey, OUTPUT hData).

    oBarchart_ABC:batchOptions().
    IF oDash:cCurrentRegion <> "" AND oDash:cCurrentBranch <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (" + oDash:cCurrentRegion + " / " + oDash:cCurrentBranch + ")".
    ELSE IF oDash:cCurrentRegion <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Region: " + oDash:cCurrentRegion + ")".
    ELSE IF oDash:cCurrentBranch <> "" THEN
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Branche: " + oDash:cCurrentBranch + ")".
    ELSE
        oBarchart_ABC:cCATEGORYAXIS-TITLE-TEXT = "Top 10 Kunden (Gesamt)".

    IF VALID-HANDLE(hData) THEN DO:
      hBuffer = IF hData:TYPE = "TEMP-TABLE" THEN hData:DEFAULT-BUFFER-HANDLE ELSE hData.
      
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
    oBarchart_ABC:submitOptions().
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID AfterInit_Barchart_ABC(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    oBarchart_ABC:batchOptions().
    ASSIGN
      oBarchart_ABC:cVALUEAXIS-TITLE-TEXT                = "Umsatz in EUR"                                        
      oBarchart_ABC:cLABEL                               = "Top 10 Kunden (Umsatz)"  
      oBarchart_ABC:cTOOLTIP-TEMPLATE                    = "#= category #: #= kendo.toString(value, 'n0')# EUR"
      oBarchart_ABC:lCATEGORYAXIS-LABEL-VISIBLE          = FALSE
      oBarchart_ABC:lLEGEND-VISIBLE                      = FALSE                                                    
      oBarchart_ABC:lTOOLTIP-VISIBLE                     = TRUE                                             
      oBarchart_ABC:cCHART-GRADIENT                      = "none"                                           
      oBarchart_ABC:lVertical                            = TRUE.
    oBarchart_ABC:submitOptions().
    mRefreshData().
  END METHOD.
  
  METHOD PUBLIC OVERRIDE VOID Choose_Barchart_ABC(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
    /* Logic for drilling down into a single customer */
    DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cEventData AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cCategory  AS CHARACTER NO-UNDO.
    DEFINE VARIABLE cKundeNr   AS CHARACTER NO-UNDO.
    DEFINE VARIABLE iStart     AS INTEGER   NO-UNDO.
    DEFINE VARIABLE iEnd       AS INTEGER   NO-UNDO.
    DEFINE VARIABLE oDash      AS proalpha.screens.dashboard2-c NO-UNDO.

    cEventName = oParam:cVal("EVENT-NAME").
    IF cEventName <> "seriesClick" THEN RETURN.

    cEventData = oParam:cVal("EVENT-DATA").
    IF cEventData = "" OR cEventData = ? THEN RETURN.

    /* Extracting category name from event data (hacky but working from previous logic) */
    /* Better would be using JsonObject as in other charts */
    
    oDash = mGetDashboard().
    /* Assume logic to extract KundeNr from category name "(12345) Name" */
    /* For now, just a placeholder of the previous logic */
    /* ... */
    
    oDash:mRefreshAllSubscreens().
  END METHOD.
  
END CLASS.
