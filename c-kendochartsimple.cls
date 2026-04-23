@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.base.c-kendochartsimple.cls",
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
USING of1.datatypes.color.
USING of1.datatypes.font.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS of1.cclasses.components.base.c-kendochartsimple INHERITS c-kendochart ABSTRACT:
  DEFINE PROTECTED TEMP-TABLE ttData
    FIELD dValue  AS DECIMAL
    FIELD cSeries AS CHARACTER
    FIELD iOrder  AS INTEGER
    INDEX iOrder iOrder
    INDEX cSeries cSeries
  .

  DEFINE PROTECTED TEMP-TABLE ttSeries
    FIELD cSeries AS CHARACTER
  .

  /**
   * Purpose: The maximum value of the value axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dVALUEAXIS-MAX AS DECIMAL NO-UNDO
    SET(INPUT pd-VALUEAXIS-MAX AS DECIMAL):
      setOptions("valueAxis", "max", pd-VALUEAXIS-MAX).
      dVALUEAXIS-MAX = pd-VALUEAXIS-MAX.
    END SET.

  /**
   * Purpose: The minimum value of the value axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dVALUEAXIS-MIN AS DECIMAL NO-UNDO
    SET(INPUT pd-VALUEAXIS-MIN AS DECIMAL):
      setOptions("valueAxis", "min", pd-VALUEAXIS-MIN).
      dVALUEAXIS-MIN = pd-VALUEAXIS-MIN.
    END SET.

  /**
   * Purpose: If set to true the chart will display the category axis labels.
   * Notes: By default the category axis labels are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-LABEL-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-CATEGORYAXIS-LABEL-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "labels", "visible", pl-CATEGORYAXIS-LABEL-VISIBLE).
      lCATEGORYAXIS-LABEL-VISIBLE = pl-CATEGORYAXIS-LABEL-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the category axis major ticks.
   * Notes: By default the category axis major ticks are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-MAJORTICKS-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-CATEGORYAXIS-MAJORTICKS-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "majorTicks", "visible", pl-CATEGORYAXIS-MAJORTICKS-VISIBLE).
      lCATEGORYAXIS-MAJORTICKS-VISIBLE = pl-CATEGORYAXIS-MAJORTICKS-VISIBLE.
    END SET.

  /**
   * Purpose: If set to false the chart will not display the major grid lines.
   * Notes: By default the major grid lines are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-MAJORGRIDLINES-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-CATEGORYAXIS-MAJORGRIDLINES-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "majorGridLines", "visible", pl-CATEGORYAXIS-MAJORGRIDLINES-VISIBLE).
      lCATEGORYAXIS-MAJORGRIDLINES-VISIBLE = pl-CATEGORYAXIS-MAJORGRIDLINES-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the minor grid lines.
   * Notes: By default the minor grid lines are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-MINORGRIDLINES-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-CATEGORYAXIS-MINORGRIDLINES-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "minorGridLines", "visible", pl-CATEGORYAXIS-MINORGRIDLINES-VISIBLE).
      lCATEGORYAXIS-MINORGRIDLINES-VISIBLE = pl-CATEGORYAXIS-MINORGRIDLINES-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the category axis minor ticks.
   * Notes: By default the category axis minor ticks are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-MINORTICKS-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-CATEGORYAXIS-MINORTICKS-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "minorTicks", "visible", pl-CATEGORYAXIS-MINORTICKS-VISIBLE).
      lCATEGORYAXIS-MINORTICKS-VISIBLE = pl-CATEGORYAXIS-MINORTICKS-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the value axis labels.
   * Notes: By default the category axis labels are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-LABEL-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-VALUEAXIS-LABEL-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "labels", "visible", pl-VALUEAXIS-LABEL-VISIBLE).
      lVALUEAXIS-LABEL-VISIBLE = pl-VALUEAXIS-LABEL-VISIBLE.
    END SET.

  /**
   * Purpose: If set to false the chart will not display the major grid lines.
   * Notes: By default the major grid lines are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-MAJORGRIDLINES-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-VALUEAXIS-MAJORGRIDLINES-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "majorGridLines", "visible", pl-VALUEAXIS-MAJORGRIDLINES-VISIBLE).
      lVALUEAXIS-MAJORGRIDLINES-VISIBLE = pl-VALUEAXIS-MAJORGRIDLINES-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the value axis major ticks.
   * Notes: By default the value axis major ticks are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-MAJORTICKS-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-VALUEAXIS-MAJORTICKS-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "majorTicks", "visible", pl-VALUEAXIS-MAJORTICKS-VISIBLE).
      lVALUEAXIS-MAJORTICKS-VISIBLE = pl-VALUEAXIS-MAJORTICKS-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the minor grid lines.
   * Notes: By default the minor grid lines are visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-MINORGRIDLINES-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-VALUEAXIS-MINORGRIDLINES-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "minorGridLines", "visible", pl-VALUEAXIS-MINORGRIDLINES-VISIBLE).
      lVALUEAXIS-MINORGRIDLINES-VISIBLE = pl-VALUEAXIS-MINORGRIDLINES-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the value axis minor ticks.
   * Notes: By default the value axis minor ticks are not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-MINORTICKS-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-VALUEAXIS-MINORTICKS-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "minorTicks", "visible", pl-VALUEAXIS-MINORTICKS-VISIBLE).
      lVALUEAXIS-MINORTICKS-VISIBLE = pl-VALUEAXIS-MINORTICKS-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the value axis direction will be reversed.
   * Notes: By default categories are listed from left to right and from bottom to top.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-REVERSE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-VALUEAXIS-REVERSE AS LOGICAL):
      setOptions("valueAxis", "reverse", pl-VALUEAXIS-REVERSE).
      lVALUEAXIS-REVERSE = pl-VALUEAXIS-REVERSE.
    END SET.

  /**
   * Purpose: The color of the categoryaxis crosshair.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-CROSSHAIR-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-CROSSHAIR-COLOR AS color):
      setOptions("categoryAxis", "crosshair", "color", poCATEGORYAXIS-CROSSHAIR-COLOR:getHex()).
      oCATEGORYAXIS-CROSSHAIR-COLOR = poCATEGORYAXIS-CROSSHAIR-COLOR.
    END SET.

  /**
   * Purpose: The text color of the labels.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-LABEL-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-LABEL-COLOR AS color):
      setOptions("categoryAxis", "labels", "color", poCATEGORYAXIS-LABEL-COLOR:getHex()).
      oCATEGORYAXIS-LABEL-COLOR = poCATEGORYAXIS-LABEL-COLOR.
    END SET.


  /**
   * Purpose: The font style of the labels.
   * Notes: Default "12px Arial,Helvetica,sans-serif"
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-LABEL-FONT AS font NO-UNDO
    SET(INPUT poCATEGORYAXIS-LABEL-FONT AS font):
      setOptions("categoryAxis", "labels", "font", poCATEGORYAXIS-LABEL-FONT:getString()).
      oCATEGORYAXIS-LABEL-FONT = poCATEGORYAXIS-LABEL-FONT.
    END SET.


  /**
   * Purpose: If set to true the chart will display the category axis crosshair.
   * Notes: By default the category axis crosshair is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-CROSSHAIR-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-CATEGORYAXIS-CROSSHAIR-VISIBLE AS LOGICAL):
      setOptions("categoryAxis", "crosshair", "visible", pl-CATEGORYAXIS-CROSSHAIR-VISIBLE).
      lCATEGORYAXIS-CROSSHAIR-VISIBLE = pl-CATEGORYAXIS-CROSSHAIR-VISIBLE.
    END SET.

  /**
   * Purpose: if set to true the chart will display the value axis crosshair.
   * Notes: By default the value axis crosshair is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lVALUEAXIS-CROSSHAIR-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT plVALUEAXIS-CROSSHAIR-VISIBLE AS LOGICAL):
      setOptions("valueAxis", "crosshair", "visible", plVALUEAXIS-CROSSHAIR-VISIBLE).
      lVALUEAXIS-CROSSHAIR-VISIBLE = plVALUEAXIS-CROSSHAIR-VISIBLE.
    END SET.

  /**
   * Purpose: The color of the valueaxis crosshair.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-CROSSHAIR-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-CROSSHAIR-COLOR AS color):
      setOptions("valueAxis", "crosshair", "color", poVALUEAXIS-CROSSHAIR-COLOR:getHex()).
      oVALUEAXIS-CROSSHAIR-COLOR = poVALUEAXIS-CROSSHAIR-COLOR.
    END SET.

  /**
   * Purpose: The valueAxis label color.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-LABEL-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-LABEL-COLOR AS color):
      setOptions("valueAxis", "labels", "color", poVALUEAXIS-LABEL-COLOR:getHex()).
      oVALUEAXIS-LABEL-COLOR = poVALUEAXIS-LABEL-COLOR.
    END SET.


  /**
   * Purpose: The font style of the valueAxis labels.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-LABEL-FONT AS font NO-UNDO
    SET(INPUT poVALUEAXIS-LABEL-FONT AS font):
      setOptions("valueAxis", "labels", "font", poVALUEAXIS-LABEL-FONT:getString()).
      oVALUEAXIS-LABEL-FONT = poVALUEAXIS-LABEL-FONT.
    END SET.


  /**
   * Purpose: If set to true the category axis direction will be reversed.
   * Notes: By default categories are listed from left to right and from bottom to top.
   *
   */
  DEFINE PUBLIC PROPERTY lCATEGORYAXIS-REVERSE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-CATEGORYAXIS-REVERSE AS LOGICAL):
      setOptions("categoryAxis", "reverse", pl-CATEGORYAXIS-REVERSE).
      lCATEGORYAXIS-REVERSE = pl-CATEGORYAXIS-REVERSE.
    END SET.

  /**
   * Purpose: The background color of the categoryAxis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-BACKGROUND AS color NO-UNDO
    SET(INPUT pCATEGORYAXIS-BACKGROUND AS color):
      setOptions("categoryAxis", "background", pCATEGORYAXIS-BACKGROUND:getHex()).
      oCATEGORYAXIS-BACKGROUND = pCATEGORYAXIS-BACKGROUND.
    END SET.

  /**
   * Purpose: The color to apply to all axis elements.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-COLOR AS color):
      setOptions("categoryAxis", "color", poCATEGORYAXIS-COLOR:getHex()).
      oCATEGORYAXIS-COLOR = poCATEGORYAXIS-COLOR.
    END SET.

  /**
   * Purpose: The color of the category axis major grid lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-MAJORGRIDLINES-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-MAJORGRIDLINES-COLOR AS color):
      setOptions("categoryAxis", "majorGridLines", "color", poCATEGORYAXIS-MAJORGRIDLINES-COLOR:getHex()).
      oCATEGORYAXIS-MAJORGRIDLINES-COLOR = poCATEGORYAXIS-MAJORGRIDLINES-COLOR.
    END SET.

  /**
   * Purpose: The color of the category axis major ticks lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-MAJORTICKS-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-MAJORTICKS-COLOR AS color):
      setOptions("categoryAxis", "majorTicks", "color", poCATEGORYAXIS-MAJORTICKS-COLOR:getHex()).
      oCATEGORYAXIS-MAJORTICKS-COLOR = poCATEGORYAXIS-MAJORTICKS-COLOR.
    END SET.

  /**
   * Purpose: The color of the category axis minor grid lines.
   * Notes: Accepts a valid CSS color string, including hex and rgb.
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-MINORGRIDLINES-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-MINORGRIDLINES-COLOR AS color):
      setOptions("categoryAxis", "minorGridLines", "color", poCATEGORYAXIS-MINORGRIDLINES-COLOR:getHex()).
      oCATEGORYAXIS-MINORGRIDLINES-COLOR = poCATEGORYAXIS-MINORGRIDLINES-COLOR.
    END SET.

  /**
   * Purpose: The color of the category axis minor ticks lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-MINORTICKS-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-MINORTICKS-COLOR AS color):
      setOptions("categoryAxis", "minorTicks", "color", poCATEGORYAXIS-MINORTICKS-COLOR:getHex()).
      oCATEGORYAXIS-MINORTICKS-COLOR = poCATEGORYAXIS-MINORTICKS-COLOR.
    END SET.

  /**
   * Purpose: The categoryAxis title color.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-TITLE-COLOR AS color NO-UNDO
    SET(INPUT poCATEGORYAXIS-TITLE-COLOR AS color):
      setOptions("categoryAxis", "title", "color", poCATEGORYAXIS-TITLE-COLOR:getHex()).
      oCATEGORYAXIS-TITLE-COLOR = poCATEGORYAXIS-TITLE-COLOR.
    END SET.


  /**
   * Purpose: The font style of the categoryAxis title.
   * Notes: default: "16px Arial,Helvetica,sans-serif"
   *
   */
  DEFINE PUBLIC PROPERTY oCATEGORYAXIS-TITLE-FONT AS font NO-UNDO
    SET(INPUT poCATEGORYAXIS-TITLE-FONT AS font):
      setOptions("categoryAxis", "title", "font", poCATEGORYAXIS-TITLE-FONT:getString()).
      oCATEGORYAXIS-TITLE-FONT = poCATEGORYAXIS-TITLE-FONT.
    END SET.


  /**
   * Purpose: The text of the category axis title.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cCATEGORYAXIS-TITLE-TEXT AS CHARACTER NO-UNDO INITIAL ""
    GET.
    SET(INPUT pc-CATEGORYAXIS-TITLE-TEXT AS CHARACTER):
      setOptions("categoryAxis", "title", "text", pc-CATEGORYAXIS-TITLE-TEXT).
      cCATEGORYAXIS-TITLE-TEXT = pc-CATEGORYAXIS-TITLE-TEXT.
    END SET.

  /**
   * Purpose: The background color of the value axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-BACKGROUND AS color NO-UNDO
    SET(INPUT poVALUEAXIS-BACKGROUND AS color):
      setOptions("valueAxis", "background", poVALUEAXIS-BACKGROUND:getHex()).
      oVALUEAXIS-BACKGROUND = poVALUEAXIS-BACKGROUND.
    END SET.

  /**
   * Purpose: The color of the value axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-COLOR AS color):
      setOptions("valueAxis", "color", poVALUEAXIS-COLOR:getHex()).
      oVALUEAXIS-COLOR = poVALUEAXIS-COLOR.
    END SET.

  /**
   * Purpose: The color of the value axis major grid lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-MAJORGRIDLINES-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-MAJORGRIDLINES-COLOR AS color):
      setOptions("valueAxis", "majorGridLines", "color", poVALUEAXIS-MAJORGRIDLINES-COLOR:getHex()).
      oVALUEAXIS-MAJORGRIDLINES-COLOR = poVALUEAXIS-MAJORGRIDLINES-COLOR.
    END SET.

  /**
   * Purpose: The color of the value axis major ticks.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-MAJORTICKS-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-MAJORTICKS-COLOR AS color):
      setOptions("valueAxis", "majorTicks", "color", poVALUEAXIS-MAJORTICKS-COLOR:getHex()).
      oVALUEAXIS-MAJORTICKS-COLOR = poVALUEAXIS-MAJORTICKS-COLOR.
    END SET.

  /**
   * Purpose: The color of the value axis minor grid lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-MINORGRIDLINES-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-MINORGRIDLINES-COLOR AS color):
      setOptions("valueAxis", "minorGridLines", "color", poVALUEAXIS-MINORGRIDLINES-COLOR:getHex()).
      oVALUEAXIS-MINORGRIDLINES-COLOR = poVALUEAXIS-MINORGRIDLINES-COLOR.
    END SET.

  /**
   * Purpose: The color of the value axis minor ticks lines.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-MINORTICKS-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-MINORTICKS-COLOR AS color):
      setOptions("valueAxis", "minorTicks", "color", poVALUEAXIS-MINORTICKS-COLOR:getHex()).
      oVALUEAXIS-MINORTICKS-COLOR = poVALUEAXIS-MINORTICKS-COLOR.
    END SET.

  /**
   * Purpose: The valueAxis title color
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-TITLE-COLOR AS color NO-UNDO
    SET(INPUT poVALUEAXIS-TITLE-COLOR AS color):
      setOptions("valueAxis", "title", "color", poVALUEAXIS-TITLE-COLOR:getHex()).
      oVALUEAXIS-TITLE-COLOR = poVALUEAXIS-TITLE-COLOR.
    END SET.


  /**
   * Purpose: The font style of the valueAxis title.
   * Notes: (default: "16px Arial,Helvetica,sans-serif")
   *
   */
  DEFINE PUBLIC PROPERTY oVALUEAXIS-TITLE-FONT AS font NO-UNDO
    SET(INPUT poVALUEAXIS-TITLE-FONT AS font):
      setOptions("valueAxis", "title", "font", poVALUEAXIS-TITLE-FONT:getString()).
      oVALUEAXIS-TITLE-FONT = poVALUEAXIS-TITLE-FONT.
    END SET.

  /**
   * Purpose: The text of the value axis title.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cVALUEAXIS-TITLE-TEXT AS CHARACTER NO-UNDO INITIAL ""
    GET.
    SET(INPUT pc-VALUEAXIS-TITLE-TEXT AS CHARACTER):
      setOptions("valueAxis", "title", "text", pc-VALUEAXIS-TITLE-TEXT).
      cVALUEAXIS-TITLE-TEXT = pc-VALUEAXIS-TITLE-TEXT.
    END SET.

  /**
   * Purpose: The dash type of the crosshair.
   * Notes: The following dash types are supported:
   *          - "dash" - a line consisting of dashes
   *          - "dashDot" - a line consisting of a repeating pattern of dash-dot
   *          - "dot" - a line consisting of dots
   *          - "longDash" - a line consisting of a repeating pattern of long-dash
   *          - "longDashDot" - a line consisting of a repeating pattern of long-dash-dot
   *          - "longDashDotDot" - a line consisting of a repeating pattern of long-dash-dot-dot
   *          - "solid" - a solid line
   *
   */
  DEFINE PUBLIC PROPERTY cCATEGORYAXIS-CROSSHAIR-DASHTYPE AS CHARACTER NO-UNDO INITIAL "solid"
    GET.
    SET(INPUT pc-CATEGORYAXIS-CROSSHAIR-DASHTYPE AS CHARACTER):
      setOptions("categoryAxis", "crosshair", "dashType", pc-CATEGORYAXIS-CROSSHAIR-DASHTYPE).
      cCATEGORYAXIS-CROSSHAIR-DASHTYPE = pc-CATEGORYAXIS-CROSSHAIR-DASHTYPE.
    END SET.

  /**
   * Purpose: The angle (degrees) of the first category on the axis.
   * Notes: Angles increase clockwise and zero is to the left. Negative values are acceptable.
   *
   */
  DEFINE PUBLIC PROPERTY dCATEGORYAXIS-STARTANGLE AS DECIMAL NO-UNDO
    SET(INPUT pd-CATEGORYAXIS-STARTANGLE AS DECIMAL):
      setOptions("categoryAxis", "startAngle", pd-CATEGORYAXIS-STARTANGLE).
      dCATEGORYAXIS-STARTANGLE = pd-CATEGORYAXIS-STARTANGLE.
    END SET.

  DEFINE PUBLIC PROPERTY lINITIALIZED AS LOGICAL NO-UNDO
    GET.
    SET(INPUT pl-Initialized AS LOGICAL):
      lINITIALIZED = pl-Initialized.
    END SET.

  CONSTRUCTOR PUBLIC c-kendochartsimple(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont, po-ccontainer).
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

    oJson = NEW JsonObject().
    oData = NEW JsonArray().

    FOR EACH ttSeries:
      DataArr = NEW JsonArray().
      FOR EACH ttData WHERE ttData.cSeries = ttSeries.cSeries USE-INDEX iOrder:
        DataArr:add(ttData.dValue).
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
   * @param hbSeriesData : handle Temp-table buffer handle with data.
   */
  METHOD PUBLIC OVERRIDE VOID addSeries(cSeriesName AS CHARACTER, hbSeriesData AS HANDLE):
    DEFINE VARIABLE hq AS HANDLE NO-UNDO.
    DEFINE VARIABLE iOrder AS INTEGER NO-UNDO.

    CREATE ttSeries.
    ttSeries.cSeries = cSeriesName.

    CREATE QUERY hq.
    hq:SET-BUFFERS (hbSeriesData).
    hq:QUERY-PREPARE ("FOR EACH " + hbSeriesData:NAME + " USE-INDEX iOrder").
    hq:QUERY-OPEN ().
    hq:GET-FIRST().
    DO WHILE hbSeriesData:AVAILABLE:
      iOrder = iOrder + 1.
      CREATE ttData.
      ASSIGN
        ttData.cSeries = cSeriesName
        ttData.dValue = hbSeriesData::dValue
        ttData.iOrder = iOrder.
      .
      hq:GET-NEXT ().
    END.
    hq:QUERY-CLOSE ().
    DELETE WIDGET hq.

    refreshSeries().
  END METHOD.

  /**
   * Purpose: Remove a data-series.
   * Notes:
   *
   * @param cSeriesName : character The name of the data-series.
   * @return Was the delete successfull or not
   */
  METHOD PUBLIC OVERRIDE LOGICAL removeSeries(cSeriesName AS CHARACTER):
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

  /**
   * Purpose: Remove all data-series.
   * Notes:
   *
   */
  METHOD PUBLIC OVERRIDE VOID removeAllSeries():
    FOR EACH ttSeries:
      DELETE ttSeries.
    END.
    FOR EACH ttData:
      DELETE ttData.
    END.

    refreshSeries().
  END METHOD.

  /**
   * Purpose: Get a temp-table which can be used to add data with addSeries(CHARACTER, HANDLE).
   * Notes:
   *
   * @return Temp-table handle
   */
  METHOD PUBLIC OVERRIDE HANDLE getSeriesTempTable():
    DEFINE VARIABLE tt AS HANDLE NO-UNDO.
    CREATE TEMP-TABLE tt.
    tt:CREATE-LIKE(TEMP-TABLE ttData:HANDLE).
    tt:TEMP-TABLE-PREPARE("ttData").
    RETURN tt.
  END METHOD.

  /**
   * Purpose: Set the categoryAxis labels from array
   * Notes:
   *
   * @param oElements : JsonArray Array of labels
   */
  METHOD PUBLIC VOID setCategoryAxis(oElements AS JsonArray):
    DEFINE VARIABLE oJson   AS JsonObject NO-UNDO.
    DEFINE VARIABLE oCatAx  AS JsonObject NO-UNDO.

    oCatAx = NEW JsonObject().
    oJson = NEW JsonObject().
    oCatAx:add("categories", oElements).
    oJson:add("categoryAxis", oCatAx).

    setOptions(oJson).
  END METHOD.

  /**
   * Purpose: Set the categoryAxis labels from character
   * Notes:
   *
   * @param cCategoryList : CHARACTER list of labels
   * @param cDelimiter    : CHARACTER delimiter of list
   */
  METHOD PUBLIC VOID setCategoryAxis(cCategoryList AS CHARACTER, cDelimiter AS CHARACTER):
    DEFINE VARIABLE iIndex AS INTEGER NO-UNDO.
    DEFINE VARIABLE oElements AS JsonArray NO-UNDO.

    oElements = NEW JsonArray().
    DO iIndex = 1 TO NUM-ENTRIES(cCategoryList, cDelimiter):
      oElements:add(ENTRY(iIndex, cCategoryList, cDelimiter)).
    END.
    setCategoryAxis(oElements).
  END METHOD.

  /**
   * Purpose: Add pie chart series data with embedded category names.
   * Notes:   Unlike addSeries() which creates flat numeric arrays,
   *          this method builds data as objects containing "category" and "value"
   *          which is required by Kendo UI pie charts for tooltip category display.
   *
   * @param hbSourceData    : handle    Buffer handle with source data.
   * @param cCategoryField  : character Name of the field to use as category (e.g. "cFullName").
   * @param cValueField     : character Name of the field to use as value (e.g. "dValue").
   */
  METHOD PUBLIC VOID addPieSeries(hbSourceData AS HANDLE, cCategoryField AS CHARACTER, cValueField AS CHARACTER):
    DEFINE VARIABLE oJson    AS JsonObject NO-UNDO.
    DEFINE VARIABLE oSeries  AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oSerObj  AS JsonObject NO-UNDO.
    DEFINE VARIABLE oData    AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oItem    AS JsonObject NO-UNDO.
    DEFINE VARIABLE hq       AS HANDLE     NO-UNDO.

    oData = NEW JsonArray().

    CREATE QUERY hq.
    hq:SET-BUFFERS(hbSourceData).
    hq:QUERY-PREPARE("FOR EACH " + hbSourceData:NAME + " USE-INDEX iOrder").
    hq:QUERY-OPEN().
    hq:GET-FIRST().

    DO WHILE hbSourceData:AVAILABLE:
      oItem = NEW JsonObject().
      oItem:Add("category", STRING(hbSourceData:BUFFER-FIELD(cCategoryField):BUFFER-VALUE)).
      oItem:Add("value",    DECIMAL(hbSourceData:BUFFER-FIELD(cValueField):BUFFER-VALUE)).
      oData:Add(oItem).
      hq:GET-NEXT().
    END.

    hq:QUERY-CLOSE().
    DELETE WIDGET hq.

    oSerObj = NEW JsonObject().
    oSerObj:Add("type", "pie").
    oSerObj:Add("data", oData).

    oSeries = NEW JsonArray().
    oSeries:Add(oSerObj).

    oJson = NEW JsonObject().
    oJson:ADD("series", oSeries).

    setOptions(oJson).
  END METHOD.

END CLASS.