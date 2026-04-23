@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.base.c-kendochart.cls",
Documentation  =
"
This class represents a chart. In a chart normally have to axis: valueAxis and categoryAxis or x and y.
",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).


USING Progress.Json.ObjectModel.JsonArray.
USING Progress.Json.ObjectModel.JsonObject.
USING Progress.Lang.*.
USING of1.cclasses.c-session.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendo.
USING of1.cclasses.widgets.iw-kendo.
USING of1.datatypes.color.
USING of1.datatypes.font.
USING t4p.skin-client.JS-COMPONENT.


CLASS of1.cclasses.components.base.c-kendochart INHERITS c-kendo ABSTRACT:
  FUNCTION GetTTParamVal RETURNS CHARACTER (htParam AS HANDLE, cAttr AS CHARACTER) IN (of1.cclasses.c-session:hCommonLibHd).
  FUNCTION SetTTParamVal RETURNS HANDLE (htParam AS HANDLE, cAttr AS CHARACTER, cVal AS CHARACTER) IN (of1.cclasses.c-session:hCommonLibHd).
  FUNCTION AddTTParam RETURNS HANDLE (htParam AS HANDLE, hTT AS HANDLE) IN (of1.cclasses.c-session:hCommonLibHd).
  FUNCTION DelTTParam RETURNS HANDLE (htParam AS HANDLE) IN (of1.cclasses.c-session:hCommonLibHd).


  DEFINE PROTECTED VARIABLE cChooseHook AS CHARACTER NO-UNDO.

  /**
   * Purpose: The chart gradient.
   * Notes: The supported values are:
   *          -"glass" (bar, column and candlestick series)
   *          -"none"
   *          -"roundedBevel" (donut and pie series)
   *          -"sharpBevel" (donut and pie series)
   *
   */
  DEFINE PUBLIC PROPERTY cCHART-GRADIENT AS CHARACTER NO-UNDO
    GET.
    SET(INPUT pc-CHART-GRADIENT AS CHARACTER):
      setOptions("seriesDefaults", "overlay", "gradient", pc-CHART-GRADIENT).
      cCHART-GRADIENT = pc-CHART-GRADIENT.
    END SET.

  DEFINE PUBLIC PROPERTY cSERIES-TYPE AS CHARACTER NO-UNDO
    GET.
    SET(INPUT pc-SERIES-TYPE AS CHARACTER):
      setOptions("seriesDefaults", "type", pc-SERIES-TYPE).
      cSERIES-TYPE = pc-SERIES-TYPE.
    END SET.

  /**
   * Purpose: The legend horizontal alignment when the legend.position is "top" or "bottom" and the vertical alignment when the legend.position is "left" or "right".
   * Notes: Default value is "center"
   *        The supported values are:
   *          -"start" - the legend is aligned to the start.
   *          -"center" - the legend is aligned to the center.
   *          -"end" - the legend is aligned to the end.
   *
   * @return CHARACTER
   */
  DEFINE PUBLIC PROPERTY cLEGEND-ALIGN AS CHARACTER NO-UNDO INITIAL "center"
    GET.
    SET(INPUT pcLEGEND-ALIGN AS CHARACTER):
      setOptions("legend", "align", pcLEGEND-ALIGN).
      cLEGEND-ALIGN = pcLEGEND-ALIGN.
    END SET.

  /**
   * Purpose: The dash type of the border.
   * Notes: Default is "solid"
   *        The following dash types are supported:
   *          -"dash" - a line consisting of dashes
   *          -"dashDot" - a line consisting of a repeating pattern of dash-dot
   *          -"dot" - a line consisting of dots
   *          -"longDash" - a line consisting of a repeating pattern of long-dash
   *          -"longDashDot" - a line consisting of a repeating pattern of long-dash-dot
   *          -"longDashDotDot" - a line consisting of a repeating pattern of long-dash-dot-dot
   *          -"solid" - a solid line
   *
   */
  DEFINE PUBLIC PROPERTY cLEGEND-BORDER-DASHTYPE AS CHARACTER NO-UNDO INITIAL "solid"
    GET.
    SET(INPUT pcLEGEND-BORDER-DASHTYPE AS CHARACTER):
      setOptions("legend", "border", "dashType", pcLEGEND-BORDER-DASHTYPE).
      cLEGEND-BORDER-DASHTYPE = pcLEGEND-BORDER-DASHTYPE.
    END SET.



  /**
   * Purpose: The background color of the chart area.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oCHARTAREA-BACKGROUND AS color NO-UNDO
    SET(INPUT poCHARTAREA-BACKGROUND AS color):
      setOptions("chartArea", "background", poCHARTAREA-BACKGROUND:getHex()).
      oCHARTAREA-BACKGROUND = poCHARTAREA-BACKGROUND.
    END SET.

  /**
   * Purpose: The background color of the legend.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-BACKGROUND AS color NO-UNDO
    SET(INPUT poLEGEND-BACKGROUND AS color):
      setOptions("legend", "background", poLEGEND-BACKGROUND:getHex()).
      oLEGEND-BACKGROUND = poLEGEND-BACKGROUND.
    END SET.

  /**
   * Purpose: The color of the legend border.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-BORDER-COLOR AS color NO-UNDO
    SET(INPUT poLEGEND-BORDER-COLOR AS color):
      setOptions("legend", "border", "color", poLEGEND-BORDER-COLOR:getHex()).
      oLEGEND-BORDER-COLOR = poLEGEND-BORDER-COLOR.
    END SET.

  /**
   * Purpose: The text color of the legends inactive labels.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-INACTIVEITEMS-LABELS-COLOR AS color NO-UNDO
    SET(INPUT poLEGEND-INACTIVEITEMS-LABELS-COLOR AS color):
      setOptions("legend", "inactiveItems", "labels", "color", poLEGEND-INACTIVEITEMS-LABELS-COLOR:getHex()).
      oLEGEND-INACTIVEITEMS-LABELS-COLOR = poLEGEND-INACTIVEITEMS-LABELS-COLOR.
    END SET.

  /**
   * Purpose: The font style of the legend inactive labels.
   * Notes: default is "12px Arial,Helvetica,sans-serif"
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-INACTIVEITEMS-LABELS-FONT AS font NO-UNDO
    SET(INPUT poLEGEND-INACTIVEITEMS-LABELS-FONT AS font):
      setOptions("legend", "inactiveItems", "labels", "font", poLEGEND-INACTIVEITEMS-LABELS-FONT:getString()).
      oLEGEND-INACTIVEITEMS-LABELS-FONT = poLEGEND-INACTIVEITEMS-LABELS-FONT.
    END SET.

  /**
   * Purpose: The text color of the legend labels.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-LABELS-COLOR AS color NO-UNDO
    SET(INPUT poLEGEND-LABELS-COLOR AS color):
      setOptions("legend", "labels", "color", poLEGEND-LABELS-COLOR:getHex()).
      oLEGEND-LABELS-COLOR = poLEGEND-LABELS-COLOR.
    END SET.

  /**
   * Purpose: The font style of the legend labels.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oLEGEND-LABELS-FONT AS font NO-UNDO
    SET(INPUT poLEGEND-LABELS-FONT AS font):
      setOptions("legend", "labels", "font", poLEGEND-LABELS-FONT:getString()).
      oLEGEND-LABELS-FONT = poLEGEND-LABELS-FONT.
    END SET.


  /**
   * Purpose: The positions of the chart legend.
   * Notes: The supported values are:
   *          -"top" - the legend is positioned on the top.
   *          -"bottom" - the legend is positioned on the bottom.
   *          -"left" - the legend is positioned on the left.
   *          -"right" - the legend is positioned on the right.
   *          -"custom" - the legend is positioned using legend.offsetX and legend.offsetY.
   *
   */
  DEFINE PUBLIC PROPERTY cLEGEND-POSITION AS CHARACTER NO-UNDO
    GET.
    SET(INPUT pc-LEGEND-POSITION AS CHARACTER):
      setOptions("legend", "position", pc-LEGEND-POSITION).
      cLEGEND-POSITION = pc-LEGEND-POSITION.
    END SET.



  /**
   * Purpose: The template which renders the tooltip.
   * Notes: The fields which can be used in the template are:
   *        - value - the category value
   *        - category - the category name
   *        - dataItem - the original data item used to construct the point. Will be null if binding to array.
   *        - series - the data series
   *        - value - the point value (either a number or an object)
   *        - runningTotal - the sum of point values since the last "runningTotal" summary point. Available for waterfall series.
   *        - total - the sum of all previous series values. Available for waterfall series.
   *
   */
  DEFINE PUBLIC PROPERTY cTOOLTIP-TEMPLATE AS CHARACTER NO-UNDO
    GET.
    SET(INPUT pc-TOOLTIP-TEMPLATE AS CHARACTER):
      setOptions("tooltip", "template", pc-TOOLTIP-TEMPLATE).
      cTOOLTIP-TEMPLATE = pc-TOOLTIP-TEMPLATE.
    END SET.

  /**
   * Purpose: The format of the labels.
   * Notes:   Format placeholders:
   *            - Area, bar, column, funnel, line and pie:
   *              - {0} - value
   *            - Bubble:
   *              - {0} - x value
   *              - {1} - y value
   *              - {2} - size value
   *              - {3} - category name
   *            - Scatter and scatterLine
   *              - {0} - x value
   *              - {1} - y value
   *            - Candlestick and OHLC
   *              - {0} - open value
   *              - {1} - high value
   *              - {2} - low value
   *              - {3} - close value
   *              - {4} - category name
   *            - RangeArea, rangeBar, rangeColumn
   *              - {0} - from value
   *              - {1} - to value
   *
   */
  DEFINE PUBLIC PROPERTY cTOOLTIP-FORMAT AS CHARACTER NO-UNDO
    GET.
    SET(INPUT pc-TOOLTIP-FORMAT AS CHARACTER):
      setOptions("tooltip", "format", pc-TOOLTIP-FORMAT).
      cTOOLTIP-FORMAT = pc-TOOLTIP-FORMAT.
    END SET.



  /**
   * Purpose: The background opacity of the chart area.
   * Notes: By default the background is opaque.
   *
   */
  DEFINE PUBLIC PROPERTY dCHARTAREA-OPACITY AS DECIMAL NO-UNDO
    GET.
    SET(INPUT pd-CHARTAREA-OPACITY AS DECIMAL):
      setOptions("chartArea", "opacity", pd-CHARTAREA-OPACITY).
      dCHARTAREA-OPACITY = pd-CHARTAREA-OPACITY.
    END SET.




  /**
   * Purpose: The width of the chart area.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY iCHARTAREA-WIDTH AS INTEGER NO-UNDO
    GET.
    SET(INPUT pi-CHARTAREA-WIDTH AS INTEGER):
      setOptions("chartArea", "width", pi-CHARTAREA-WIDTH).
      iCHARTAREA-WIDTH = pi-CHARTAREA-WIDTH.
    END SET.

  /**
   * Purpose: The width of the border in pixels.
   * Notes: By default the border width is set to zero which means that the border will not appear.
   *
   */
  DEFINE PUBLIC PROPERTY iLEGEND-BORDER-WIDTH AS INTEGER NO-UNDO INITIAL 0
    GET.
    SET(INPUT piLEGEND-BORDER-WIDTH AS INTEGER):
      setOptions("legend", "border", "width", piLEGEND-BORDER-WIDTH).
      iLEGEND-BORDER-WIDTH = piLEGEND-BORDER-WIDTH.
    END SET.

  /**
   * Purpose: The legend height when the legend.orientation is set to "vertical".
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY iLEGEND-HEIGHT AS INTEGER NO-UNDO
    SET(INPUT piLEGEND-HEIGHT AS INTEGER):
      setOptions("legend", "height", piLEGEND-HEIGHT).
      iLEGEND-HEIGHT = piLEGEND-HEIGHT.
    END SET.

  /**
   * Purpose: The legend width when the legend.orientation is set to "horizontal".
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY iLEGEND-WIDTH AS INTEGER NO-UNDO
    SET(INPUT piLEGEND-WIDTH AS INTEGER):
      setOptions("legend", "width", piLEGEND-WIDTH).
      iLEGEND-HEIGHT = piLEGEND-WIDTH.
    END SET.

   /**
   * Purpose: The Y offset of the chart legend. The offset is relative to the
   *          current position of the legend. For instance, a value of 20 will
   *          move the legend 20 pixels down from its initial position. A negative
   *          value will move the legend upwards from its current position.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY iLEGEND-OFFSETY AS INTEGER NO-UNDO
    SET(INPUT piLEGEND-OFFSETY AS INTEGER):
      setOptions("legend", "offsetY", piLEGEND-OFFSETY).
      iLEGEND-OFFSETY = piLEGEND-OFFSETY.
    END SET.

  /**
   * Purpose: The X offset of the chart legend. The offset is relative to the
   *          default position of the legend. For instance, a value of 20 will
   *          move the legend 20 pixels to the right of its initial position.
   *          A negative value will move the legend to the left of its current
   *          position.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY iLEGEND-OFFSETX AS INTEGER NO-UNDO
    SET(INPUT piLEGEND-OFFSETX AS INTEGER):
      setOptions("legend", "offsetX", piLEGEND-OFFSETX).
      iLEGEND-OFFSETX = piLEGEND-OFFSETX.
    END SET.

  /**
   * Purpose: If set to true the legend items will be reversed.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY lLEGEND-REVERSE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT plLEGEND-REVERSE AS LOGICAL):
      setOptions("legend", "reverse", plLEGEND-REVERSE).
      lLEGEND-REVERSE = plLEGEND-REVERSE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the legend.
   * Notes: By default the chart legend is visible.
   *
   */
  DEFINE PUBLIC PROPERTY lLEGEND-VISIBLE AS LOGICAL NO-UNDO INITIAL TRUE
    GET.
    SET(INPUT pl-LEGEND-VISIBLE AS LOGICAL):
      setOptions("legend", "visible", pl-LEGEND-VISIBLE).
      lLEGEND-VISIBLE = pl-LEGEND-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the series labels.
   * Notes: By default chart series labels are not displayed.
   *
   */
  DEFINE PUBLIC PROPERTY lSERIES-LABELS-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-SERIES-LABELS-VISIBLE AS LOGICAL):
      setOptions("seriesDefaults", "labels", "visible", pl-SERIES-LABELS-VISIBLE).
      lSERIES-LABELS-VISIBLE = pl-SERIES-LABELS-VISIBLE.
    END SET.

  /**
   * Purpose: A boolean value indicating if the series should be stacked.
   * Notes: By default chart series are not stacked. The stack options is supported when type is set to "bar", "column",
   *        "line", "area", "verticalLine", "verticalArea", "radarLine", "radarArea" or "radarColumn".
   *
   */
  DEFINE PUBLIC PROPERTY lSERIES-STACKED AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-SERIES-STACKED AS LOGICAL):
      setOptions("seriesDefaults", "stack", pl-SERIES-STACKED).
      lSERIES-STACKED = pl-SERIES-STACKED.
    END SET.



  /**
   * Purpose: If set to true the chart will display the series tooltip.
   * Notes: By default the series tooltip is not displayed.
   *
   */
  DEFINE PUBLIC PROPERTY lTOOLTIP-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-TOOLTIP-VISIBLE AS LOGICAL):
      setOptions("tooltip", "visible", pl-TOOLTIP-VISIBLE).
      lTOOLTIP-VISIBLE = pl-TOOLTIP-VISIBLE.
    END SET.




  METHOD PROTECTED OVERRIDE CHARACTER getLABEL(pc-LABEL AS CHARACTER):
    RETURN pc-LABEL.
  END METHOD.

  METHOD PROTECTED OVERRIDE CHARACTER setLABEL(pc-LABEL AS CHARACTER):
    setOptions("title", "text", pc-LABEL).
    RETURN pc-LABEL.
  END METHOD.

  /**
   * Purpose: Initialize a new object, this will be called from child classes or internally for creation.
   * Notes:
   *
   * @param ph-BufCont : handle
   * @param po-ccontainer : c-component
   */
  CONSTRUCTOR PUBLIC c-kendochart(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont,  po-ccontainer).

    /* Init all properties of non standard datatypes */
  END CONSTRUCTOR.

  METHOD PROTECTED OVERRIDE JsonObject getInitOptions(ph-BufCont AS HANDLE):
    DEFINE VARIABLE oOpt  AS JsonObject NO-UNDO.
    DEFINE VARIABLE oSub  AS JsonObject NO-UNDO.
    DEFINE VARIABLE oArr  AS JsonArray  NO-UNDO.
    DEFINE VARIABLE iCnt  AS INTEGER    NO-UNDO.

    /* Build options json */
    oOpt = NEW JsonObject().

    oSub = NEW JsonObject().
    oSub:Add("labels", NEW JsonObject()).
    oSub:Add("type", getType()).
    oOpt:add("seriesDefaults", oSub).

    IF ph-BufCont::CListItemPairs <> ? AND ph-BufCont::CListItemPairs <> "" THEN DO:
      oSub = NEW JsonObject().
      oArr = NEW JsonArray().
      DO iCnt = 1 TO NUM-ENTRIES(ph-BufCont::CListItemPairs):
        oArr:Add(ENTRY(iCnt, ph-BufCont::CListItemPairs)).
      END.
      oSub:ADD("categories", oArr).

      oOpt:add("categoryAxis", oSub).
    END.
    RETURN oOpt.
  END METHOD.
  
  METHOD PUBLIC VOID setCategories (cCategories AS CHARACTER):
    DEFINE VARIABLE oArr AS JsonArray NO-UNDO.
    DEFINE VARIABLE iCnt AS INTEGER NO-UNDO.
    oArr = NEW JsonArray().
    DO iCnt = 1 TO NUM-ENTRIES(cCategories):
      oArr:Add(ENTRY(iCnt, cCategories)).
    END.
    setOptions("categoryAxis", "categories", oArr).
  END METHOD.


  METHOD PROTECTED OVERRIDE CHARACTER getDependency():
    RETURN "../chart-loader".
  END METHOD.

  METHOD PROTECTED OVERRIDE CHARACTER getComponentName():
    RETURN "kendoChart".
  END METHOD.

  /**
   * Purpose: Get the type of the chart.
   * Notes:
   *
   * @return The type
   */
  METHOD PROTECTED ABSTRACT CHARACTER getType().

  /**
   * Purpose: Add a data-series to the chart.
   * Notes: Get the temp-table from getSeriesTempTable().
   *
   * @param cSeriesName : character Name of the data-series.
   * @param hbSeriesData : handle Temp-table with data.
   */
  METHOD PUBLIC ABSTRACT VOID addSeries(cSeriesName AS CHARACTER, hbSeriesData AS HANDLE).

  /**
   * Purpose: Remove a data-series.
   * Notes:
   *
   * @param cSeriesName : character The name of the data-series.
   * @return Was the delete successfull or not
   */
  METHOD PUBLIC ABSTRACT LOGICAL removeSeries(cSeriesName AS CHARACTER).

  /**
   * Purpose: Remove all data-series.
   * Notes:
   *
   */
  METHOD PUBLIC ABSTRACT VOID removeAllSeries().

  /**
   * Purpose: Get a temp-table which can be used to add data with addSeries(CHARACTER, HANDLE).
   * Notes:
   *
   * @return Temp-table handle
   */
  METHOD PUBLIC ABSTRACT HANDLE getSeriesTempTable().

  METHOD PUBLIC OVERRIDE VOID eCHOOSE(oEventObject AS CLASS of1.cclasses.components.events.c-eventobject ):
    SUPER:eCHOOSE(oEventObject).

    DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.

    cEventName = oEventObject:cVal("EVENT-NAME").

    IF  cChooseHook <> "" AND
       (cEventName = "seriesClick"      OR
        cEventName = "legendItemClick"  OR
        cEventName = "noteClick"        OR
        cEventName = "axisLabelClick")
    THEN mCallHookMethod(cChooseHook, oEventObject).
  END METHOD.

  /**
   * Purpose: Create this component
   * Notes:
   *
   * @param ph-BufCont : handle Buffer object of component temp-table
   * @param po-cobject : c-component
   */
  METHOD PROTECTED OVERRIDE VOID CreComponent(ph-BufCont AS HANDLE, po-cobject AS CLASS c-component):
    SUPER:CreComponent(ph-BufCont, po-cobject).

    cChooseHook = ph-BufCont::ecChoose.
    IF cChooseHook <> "" THEN DO:
        owKendo:SUBSCRIBE("seriesClick").
        owKendo:SUBSCRIBE("axisLabelClick").
        owKendo:SUBSCRIBE("noteClick").
        owKendo:SUBSCRIBE("legendItemClick").
    END.
  END METHOD.
END CLASS.