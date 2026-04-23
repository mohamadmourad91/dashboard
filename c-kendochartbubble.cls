@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.base.c-kendochartbubble.cls",
Documentation  =
"

",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).

USING Progress.Json.ObjectModel.JsonArray.
USING Progress.Json.ObjectModel.JsonObject.
USING Progress.Lang.*.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendochart.
USING of1.cclasses.components.base.c-kendochartadvanced.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS of1.cclasses.components.c-kendochartbubble INHERITS c-kendochartadvanced:


  DEFINE PROTECTED TEMP-TABLE ttData
    FIELD dX      AS DECIMAL
    FIELD dY      AS DECIMAL
    FIELD iSize   AS INTEGER
    FIELD cCat    AS CHARACTER
    FIELD cSeries AS CHARACTER
    INDEX cSeries cSeries
  .

  DEFINE PROTECTED TEMP-TABLE ttSeries
    FIELD cSeries AS CHARACTER
  .

  CONSTRUCTOR PUBLIC c-kendochartbubble(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont,  po-ccontainer).
  END CONSTRUCTOR.

  /**
   * Purpose: Set the series option in chart based on ttContent
   * Notes:
   *
   */
  METHOD PROTECTED VOID refreshSeries():
    DEFINE VARIABLE oJson     AS JsonObject NO-UNDO.
    DEFINE VARIABLE oData     AS JsonArray  NO-UNDO.
    DEFINE VARIABLE DataArr   AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oDataObj  AS JsonObject NO-UNDO.
    DEFINE VARIABLE oValue    AS JsonObject NO-UNDO.

    oJson = NEW JsonObject().
    oData = NEW JsonArray().

    FOR EACH ttSeries:
      DataArr = NEW JsonArray().

      FOR EACH ttData WHERE ttData.cSeries = ttSeries.cSeries:
        oValue = NEW JsonObject().
        oValue:add("x", ttData.dX).
        oValue:add("y", ttData.dY).
        oValue:add("size", ttData.iSize).
        oValue:add("category", ttData.cCat).
        DataArr:add(oValue).
      END.

      oDataObj = NEW JsonObject().
      oDataObj:Add("name", ttSeries.cSeries).
      oDataObj:Add("data", DataArr).

      oData:Add(oDataObj).
    END.

    oJson:ADD("series", oData).
    setOptions(oJson).
  END METHOD.

  /**
   * Purpose: Add a data-series to the chart.
   * Notes: Get the temp-table from getSeriesTempTable().
   *
   * @param cSeriesName : character Name of the data-series.
   * @param hbSeriesData : handle Temp-table with data.
   */
  METHOD OVERRIDE PUBLIC VOID addSeries( INPUT cSeriesName AS CHARACTER, INPUT hbSeriesData AS HANDLE ):
    DEFINE VARIABLE hq AS HANDLE NO-UNDO.

    CREATE ttSeries.
    ttSeries.cSeries = cSeriesName.

    CREATE QUERY hq.
    hq:SET-BUFFERS (hbSeriesData).
    hq:QUERY-PREPARE ("FOR EACH " + hbSeriesData:NAME).
    hq:QUERY-OPEN ().
    hq:GET-FIRST().
    DO WHILE hbSeriesData:AVAILABLE:
      CREATE ttData.
      ASSIGN
        ttData.cSeries = cSeriesName
        ttData.dX = hbSeriesData::dX
        ttData.dY = hbSeriesData::dY
        ttData.cCat = hbSeriesData::cCat
        ttData.iSize = hbSeriesData::iSize
      .
      hq:GET-NEXT().
    END.
    hq:QUERY-CLOSE ().
    DELETE WIDGET hq.
    refreshSeries().
  END METHOD.

  /**
   * Purpose: Get a temp-table which can be used to add data with addSeries(CHARACTER, HANDLE).
   * Notes:
   *
   * @return Temp-table handle
   */
  METHOD OVERRIDE PUBLIC HANDLE getSeriesTempTable(  ):
    DEFINE VARIABLE tt AS HANDLE NO-UNDO.
    CREATE TEMP-TABLE tt.
    tt:CREATE-LIKE(TEMP-TABLE ttData:HANDLE).
    tt:TEMP-TABLE-PREPARE("ttData").
    RETURN tt.
  END METHOD.

  /**
   * Purpose: Get the type of the chart.
   * Notes:
   *
   * @return The type
   */
  METHOD OVERRIDE PROTECTED CHARACTER getType(  ):
    RETURN "bubble".
  END METHOD.

  /**
   * Purpose: Remove all data-series.
   * Notes:
   *
   */
  METHOD OVERRIDE PUBLIC VOID removeAllSeries(  ):
    FOR EACH ttSeries:
      DELETE ttSeries.
    END.
    FOR EACH ttData:
      DELETE ttData.
    END.

    refreshSeries().
  END METHOD.

  /**
   * Purpose: Remove a data-series.
   * Notes:
   *
   * @param cSeriesName : character The name of the data-series.
   * @return Was the delete successfull or not
   */
  METHOD OVERRIDE PUBLIC LOGICAL removeSeries(cSeriesName AS CHARACTER ):
    DEFINE VARIABLE lDel AS LOGICAL NO-UNDO.

    FIND FIRST ttSeries WHERE ttSeries.cSeries = cSeriesName NO-ERROR.
    IF AVAILABLE ttSeries THEN DO:
      DELETE ttSeries.
      lDel = TRUE.
    END.

    FOR EACH ttData WHERE ttData.cSeries = cSeriesName:
      DELETE ttData.
    END.

    refreshSeries().

    RETURN lDel.
  END METHOD.

END CLASS.