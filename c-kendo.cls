
 /*------------------------------------------------------------------------
    File        : c-kendo
    Purpose     :
    Syntax      :
    Description :
    Author(s)   : michael.barfs
    Created     : Fri Oct 20 17:03:04 CEST 2017
    Notes       :
  ----------------------------------------------------------------------*/

USING Progress.Json.ObjectModel.JsonArray.
USING Progress.Json.ObjectModel.JsonObject.
USING Progress.Lang.*.
USING of1.cclasses.c-session.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.widgets.iw-kendo.


CLASS of1.cclasses.components.base.c-kendo INHERITS c-component ABSTRACT:

  DEFINE PROTECTED VARIABLE owKendo AS iw-kendo NO-UNDO.
  DEFINE PROTECTED VARIABLE cAfterInitHook AS CHARACTER NO-UNDO.
  DEFINE PROTECTED VARIABLE lLoaded AS LOGICAL NO-UNDO.

  METHOD PUBLIC OVERRIDE VOID eCHOOSE(oEventObject AS CLASS of1.cclasses.components.events.c-eventobject ):
    DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.

    cEventName = oEventObject:cVal("EVENT-NAME").

    IF cEventName = "loaded" THEN DO:
      lLoaded = TRUE.
      IF cAfterInitHook <> "" THEN mCallHookMethod(cAfterInitHook, oEventObject).
    END.
  END METHOD.


  /**
   * Purpose: Initialize a new object, this will be called from child classes or internally for creation.
   * Notes:
   *
   * @param ph-BufCont : handle
   * @param po-ccontainer : c-component
   */
  CONSTRUCTOR PUBLIC c-kendo(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont,  po-ccontainer).
    CreComponent (ph-BufCont, po-ccontainer).
  END CONSTRUCTOR.
  
  DEFINE PRIVATE   VARIABLE oOptionsBatch AS JsonObject NO-UNDO.

  /**
   * Purpose: Set options of kendo ui chart
   * Notes:
   *
   * @param oJson : JsonObject Object which to set. Have a look at
   *        https://docs.telerik.com/kendo-ui/api/javascript/dataviz/ui/chart
   */
  METHOD PROTECTED VOID setOptions(oJson AS JsonObject):
    DEFINE VARIABLE cJson AS CHARACTER NO-UNDO.
    
    IF VALID-OBJECT(oOptionsBatch) THEN DO:
      mergeObjects(oOptionsBatch, oJson).
      RETURN.
    END.
    
    oJson:Write(cJson).
    IF lLoaded THEN
      owKendo:call("setOptions", "[" + cJson + "]").
  END METHOD.
  
  METHOD PRIVATE VOID mergeObjects (oTarget AS JsonObject, oSource AS JsonObject):
    DEFINE VARIABLE cNames AS CHARACTER EXTENT NO-UNDO.
    DEFINE VARIABLE i AS INTEGER NO-UNDO.
    
    cNames = oSource:GetNames().
    
    DO i = 1 TO EXTENT(cNames):
      IF oSource:GetType(cNames[i]) = Progress.Json.ObjectModel.JsonDataType:OBJECT
          AND oTarget:Has(cNames[i])
          AND oTarget:GetType(cNames[i]) = Progress.Json.ObjectModel.JsonDataType:OBJECT THEN DO:
        mergeObjects(oTarget:GetJsonObject(cNames[i]), oSource:GetJsonObject(cNames[i])).
      END. ELSE DO:
        IF oTarget:Has(cNames[i]) THEN DO:
          CASE oSource:GetType(cNames[i]):
            WHEN Progress.Json.ObjectModel.JsonDataType:ARRAY THEN
              oTarget:Set(cNames[i], oSource:GetJsonArray(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:BOOLEAN THEN
              oTarget:Set(cNames[i], oSource:GetLogical(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:NULL THEN
              oTarget:SetNull(cNames[i]).
            WHEN Progress.Json.ObjectModel.JsonDataType:NUMBER THEN
              oTarget:Set(cNames[i], oSource:GetDecimal(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:OBJECT THEN
              oTarget:Set(cNames[i], oSource:GetJsonObject(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:STRING THEN
              oTarget:Set(cNames[i], oSource:GetLongchar(cNames[i])).
          END.
        END. ELSE DO:
          CASE oSource:GetType(cNames[i]):
            WHEN Progress.Json.ObjectModel.JsonDataType:ARRAY THEN
              oTarget:Add(cNames[i], oSource:GetJsonArray(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:BOOLEAN THEN
              oTarget:Add(cNames[i], oSource:GetLogical(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:NULL THEN
              oTarget:AddNull(cNames[i]).
            WHEN Progress.Json.ObjectModel.JsonDataType:NUMBER THEN
              oTarget:Add(cNames[i], oSource:GetDecimal(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:OBJECT THEN
              oTarget:Add(cNames[i], oSource:GetJsonObject(cNames[i])).
            WHEN Progress.Json.ObjectModel.JsonDataType:STRING THEN
              oTarget:Add(cNames[i], oSource:GetLongchar(cNames[i])).
          END.
        END.
      END.
    END.
  END METHOD.
  
  METHOD PUBLIC VOID batchOptions ():
    IF VALID-OBJECT(oOptionsBatch) THEN RETURN.
    
    oOptionsBatch = NEW JsonObject().
  END METHOD.
  
  METHOD PUBLIC VOID submitOptions ():
    DEFINE VARIABLE cJson AS CHARACTER NO-UNDO.
    IF NOT VALID-OBJECT(oOptionsBatch) THEN RETURN.

    oOptionsBatch:Write(cJson).
    oOptionsBatch = ?.
    IF lLoaded THEN
      owKendo:call("setOptions", "[" + cJson + "]").
  END METHOD.

  /**
   * Purpose: Create this component
   * Notes:
   *
   * @param ph-BufCont : handle Buffer object of component temp-table
   * @param po-cobject : c-component
   */
  METHOD PROTECTED VOID CreComponent(ph-BufCont AS HANDLE, po-cobject AS CLASS c-component):
    DEFINE VARIABLE httMoveSysCont  AS HANDLE     NO-UNDO.
    DEFINE VARIABLE cOpt            AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iCnt            AS INTEGER    NO-UNDO.
    DEFINE VARIABLE oOpt            AS JsonObject NO-UNDO.
    DEFINE VARIABLE oSub            AS JsonObject NO-UNDO.
    DEFINE VARIABLE oArr            AS JsonArray  NO-UNDO.

    httMoveSysCont = of1.cclasses.c-session:mGetMoveSysCont(cID).
    mSetAttrDefaults(httMoveSysCont).

    IF of1.cclasses.c-session:cWindow-System = "AJAX"
      THEN oNativeObj = c-session:mCreateWidget(THIS-OBJECT, po-cObject:oFrm, ph-BufCont::cid, "w-kendo-html5").
/*     THEN oNativeObj = c-session:mCreateWidget(THIS-OBJECT, po-cObject:oFrm, ph-BufCont::cid, "w-kendo").*/
    ELSE oNativeObj = c-session:mCreateWidget(THIS-OBJECT, po-cObject:oFrm, ph-BufCont::cid, "w-kendo").

    owKendo = CAST(oNativeObj,iw-kendo).

    owKendo:setBASE-URL(getBaseURL()).
    owKendo:ADD-DEPENDENCY("../addstyles").
    owKendo:ADD-DEPENDENCY(getDependency()).
    owKendo:setCOMPONENT-NAME(getComponentName()).

    getInitOptions(ph-BufCont):Write(cOpt).
    owKendo:INIT(cOpt).

    owKendo:setComponentObj(THIS-OBJECT).
    owKendo:subscribe_CHOOSE(THIS-OBJECT).
    mNativeWidgetCreated(ph-BufCont).
    cAfterInitHook = ph-BufCont::ecAfterInit.

    lDATA-INPUT = FALSE.
  END METHOD.

  METHOD PROTECTED ABSTRACT JsonObject getInitOptions(ph-BufCont AS HANDLE).
  METHOD PROTECTED ABSTRACT CHARACTER getDependency().
  METHOD PROTECTED ABSTRACT CHARACTER getComponentName().


  METHOD PROTECTED CHARACTER getBaseURL():
    DEFINE VARIABLE cBase AS CHARACTER NO-UNDO INIT ".".
    
    IF c-session:cWebserverURL > ""  THEN DO: 
      cBase = c-session:cWebserverURL + "/kendo/js/".
    END. ELSE DO: 
      FILE-INFORMATION:FILE-NAME = "of1/resources/kendo/js/".
      cBase = FILE-INFO:FULL-PATHNAME.
    END.
    
    RETURN cBase.
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param cValue : CHARACTER Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, cValue AS CHARACTER):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().

    jsonOb3:add(cKey3, cValue).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param cKey4 : CHARACTER key
   * @param cValue : CHARACTER Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, cKey4 AS CHARACTER, cValue AS CHARACTER):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb4 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().
    jsonOb4 = NEW JsonObject().

    jsonOb3:add(cKey4, cValue).
    jsonOb2:add(cKey3, jsonOb4).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cValue : CHARACTER Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cValue AS CHARACTER):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().

    jsonOb2:add(cKey2, cValue).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param dValue : DECIMAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, dValue AS DECIMAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().

    jsonOb3:add(cKey3, dValue).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param cKey4 : CHARACTER key
   * @param dValue : DECIMAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, cKey4 AS CHARACTER, dValue AS DECIMAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb4 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().
    jsonOb4 = NEW JsonObject().

    jsonOb4:add(cKey4, dValue).
    jsonOb3:add(cKey3, jsonOb4).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param dValue : DECIMAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, dValue AS DECIMAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().

    jsonOb2:add(cKey2, dValue).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param iValue : INTEGER Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, iValue AS INTEGER):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().

    jsonOb3:add(cKey3, iValue).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param iValue : INTEGER Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, iValue AS INTEGER):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().

    jsonOb2:add(cKey2, iValue).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param lValue : LOGICAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, lValue AS LOGICAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().

    jsonOb3:add(cKey3, lValue).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param cKey3 : CHARACTER key
   * @param cKey4 : CHARACTER key
   * @param lValue : LOGICAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, cKey3 AS CHARACTER, cKey4 AS CHARACTER, lValue AS LOGICAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb4 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().
    jsonOb3 = NEW JsonObject().
    jsonOb4 = NEW JsonObject().

    jsonOb4:add(cKey4, lValue).
    jsonOb3:add(cKey3, jsonOb4).
    jsonOb2:add(cKey2, jsonOb3).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param cKey2 : CHARACTER key
   * @param lValue : LOGICAL Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, lValue AS LOGICAL):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
    DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().
    jsonOb2 = NEW JsonObject().

    jsonOb2:add(cKey2, lValue).
    jsonOb1:Add(cKey1, jsonOb2).
    setOptions(jsonOb1).
  END METHOD.

    /**
     * Purpose: Set options of kendo ui chart using nested objects with key value
     * Notes:
     *
     * @param cKey1 : CHARACTER key
     * @param cKey2 : CHARACTER key
     * @param oValue : JsonArray Value
     */
    METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, cKey2 AS CHARACTER, oValue AS JsonArray):
        DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.
        DEFINE VARIABLE jsonOb2 AS JsonObject NO-UNDO.
        DEFINE VARIABLE jsonOb3 AS JsonObject NO-UNDO.

        jsonOb1 = NEW JsonObject().
        jsonOb2 = NEW JsonObject().

        jsonOb2:add(cKey2, oValue).
        jsonOb1:Add(cKey1, jsonOb2).
        setOptions(jsonOb1).
    END METHOD.

  /**
   * Purpose: Set options of kendo ui chart using nested objects with key value
   * Notes:
   *
   * @param cKey1 : CHARACTER key
   * @param oValue : JsonArray Value
   */
  METHOD PROTECTED VOID setOptions(cKey1 AS CHARACTER, oValue AS JsonArray):
    DEFINE VARIABLE jsonOb1 AS JsonObject NO-UNDO.

    jsonOb1 = NEW JsonObject().

    jsonOb1:Add(cKey1, oValue).
    setOptions(jsonOb1).
  END METHOD.
END CLASS.