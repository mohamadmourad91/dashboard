@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.base.c-kendochartadvanced.cls",
Documentation  =
"

",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).

USING Progress.Lang.*.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendochart.
USING of1.datatypes.color.
USING of1.datatypes.font.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS of1.cclasses.components.base.c-kendochartadvanced INHERITS c-kendochart ABSTRACT:



  /**
   * Purpose: If set to true the chart will display the scatter chart x axis crosshair.
   * Notes: By default the scatter chart x axis crosshair is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lX-AXIS-CROSSHAIR-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-X-AXIS-CROSSHAIR-VISIBLE AS LOGICAL):
      setOptions("xAxis", "crosshair", "visible", pl-X-AXIS-CROSSHAIR-VISIBLE).
      lX-AXIS-CROSSHAIR-VISIBLE = pl-X-AXIS-CROSSHAIR-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the scatter chart x axis crosshair tooltip.
   * Notes: By default the scatter chart x axis crosshair tooltip is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lX-AXIS-CROSSHAIR-TOOLTIP-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-X-AXIS-CROSSHAIR-TOOLTIP-VISIBLE AS LOGICAL):
      setOptions("xAxis", "crosshair", "tooltip", "visible", pl-X-AXIS-CROSSHAIR-TOOLTIP-VISIBLE).
      lX-AXIS-CROSSHAIR-TOOLTIP-VISIBLE = pl-X-AXIS-CROSSHAIR-TOOLTIP-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the scatter chart y axis crosshair.
   * Notes: By default the scatter chart y axis crosshair is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lY-AXIS-CROSSHAIR-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-Y-AXIS-CROSSHAIR-VISIBLE AS LOGICAL):
      setOptions("yAxis", "crosshair", "visible", pl-Y-AXIS-CROSSHAIR-VISIBLE).
      lY-AXIS-CROSSHAIR-VISIBLE = pl-Y-AXIS-CROSSHAIR-VISIBLE.
    END SET.

  /**
   * Purpose: If set to true the chart will display the scatter chart y axis crosshair tooltip.
   * Notes: By default the scatter chart y axis crosshair tooltip is not visible.
   *
   */
  DEFINE PUBLIC PROPERTY lY-AXIS-CROSSHAIR-TOOLTIP-VISIBLE AS LOGICAL NO-UNDO INITIAL FALSE
    GET.
    SET(INPUT pl-Y-AXIS-CROSSHAIR-TOOLTIP-VISIBLE AS LOGICAL):
      setOptions("yAxis", "crosshair", "tooltip", "visible", pl-Y-AXIS-CROSSHAIR-TOOLTIP-VISIBLE).
      lY-AXIS-CROSSHAIR-TOOLTIP-VISIBLE = pl-Y-AXIS-CROSSHAIR-TOOLTIP-VISIBLE.
    END SET.

  /**
   * Purpose: The x-axis title color
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cX-AXIS-TITLE-COLOR AS color NO-UNDO
    SET(INPUT pcX-AXIS-TITLE-COLOR AS color):
      setOptions("yAxis", "title", "color", pcX-AXIS-TITLE-COLOR:getHex()).
      cX-AXIS-TITLE-COLOR = pcX-AXIS-TITLE-COLOR.
    END SET.

  /**
   * Purpose: The x-axis title font
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cX-AXIS-TITLE-FONT AS font NO-UNDO
    SET(INPUT pcX-AXIS-TITLE-FONT AS font):
      setOptions("yAxis", "title", "font", pcX-AXIS-TITLE-FONT:getString()).
      cX-AXIS-TITLE-FONT = pcX-AXIS-TITLE-FONT.
    END SET.

  /**
   * Purpose: The text of the xAxis title.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cX-AXIS-TITLE-TEXT AS CHARACTER NO-UNDO INITIAL ""
    GET.
    SET(INPUT pc-X-AXIS-TITLE-TEXT AS CHARACTER):
      setOptions("xAxis", "title", "text", pc-X-AXIS-TITLE-TEXT).
      cX-AXIS-TITLE-TEXT = pc-X-AXIS-TITLE-TEXT.
    END SET.

  /**
   * Purpose: The y-axis title color
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cY-AXIS-TITLE-COLOR AS color NO-UNDO
    SET(INPUT pcY-AXIS-TITLE-COLOR AS color):
      setOptions("xAxis", "title", "color", pcY-AXIS-TITLE-COLOR:getHex()).
      cY-AXIS-TITLE-COLOR = pcY-AXIS-TITLE-COLOR.
    END SET.

  /**
   * Purpose: The y-axis title font
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cY-AXIS-TITLE-FONT AS font NO-UNDO
    SET(INPUT pcY-AXIS-TITLE-FONT AS font):
      setOptions("xAxis", "title", "font", pcY-AXIS-TITLE-FONT:getString()).
      cY-AXIS-TITLE-FONT = pcY-AXIS-TITLE-FONT.
    END SET.

  /**
   * Purpose: The text of the yAxis title.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY cY-AXIS-TITLE-TEXT AS CHARACTER NO-UNDO INITIAL ""
    GET.
    SET(INPUT pc-Y-AXIS-TITLE-TEXT AS CHARACTER):
      setOptions("yAxis", "title", "text", pc-Y-AXIS-TITLE-TEXT).
      cY-AXIS-TITLE-TEXT = pc-Y-AXIS-TITLE-TEXT.
    END SET.

  /**
   * Purpose: The minimum value of the xaxis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dX-AXIS-MIN AS DECIMAL NO-UNDO
    SET(INPUT pd-X-AXIS-MIN AS DECIMAL):
      setOptions("xAxis", "min", pd-X-AXIS-MIN).
      dX-AXIS-MIN = pd-X-AXIS-MIN.
    END SET.

  /**
   * Purpose: The maximum value of the xaxis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dX-AXIS-MAX AS DECIMAL NO-UNDO
    SET(INPUT pd-X-AXIS-MAX AS DECIMAL):
      setOptions("xAxis", "max", pd-X-AXIS-MAX).
      dX-AXIS-MAX = pd-X-AXIS-MAX.
    END SET.

  /**
   * Purpose: Value at which the Y axis crosses this X axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dX-AXIS-AXISCROSSING AS DECIMAL NO-UNDO INITIAL 0
    GET.
    SET(INPUT pd-X-AXIS-AXISCROSSING AS DECIMAL):
      setOptions("xAxis", "axisCrossingValue", pd-X-AXIS-AXISCROSSING).
      dX-AXIS-AXISCROSSING = pd-X-AXIS-AXISCROSSING.
    END SET.

  /**
   * Purpose: The minimum value of the yaxis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dY-AXIS-MIN AS DECIMAL NO-UNDO
    SET(INPUT pd-Y-AXIS-MIN AS DECIMAL):
      setOptions("yAxis", "min", pd-Y-AXIS-MIN).
      dY-AXIS-MIN = pd-Y-AXIS-MIN.
    END SET.

  /**
   * Purpose: The maximum value of the yaxis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dY-AXIS-MAX AS DECIMAL NO-UNDO
    SET(INPUT pd-Y-AXIS-MAX AS DECIMAL):
      setOptions("yAxis", "max", pd-Y-AXIS-MAX).
      dY-AXIS-MAX = pd-Y-AXIS-MAX.
    END SET.

  /**
   * Purpose: Value at which the X axis crosses this Y axis.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY dY-AXIS-AXISCROSSING AS DECIMAL NO-UNDO INITIAL 0
    GET.
    SET(INPUT pd-Y-AXIS-AXISCROSSING AS DECIMAL):
      setOptions("yAxis", "axisCrossingValue", pd-Y-AXIS-AXISCROSSING).
      dY-AXIS-AXISCROSSING = pd-Y-AXIS-AXISCROSSING.
    END SET.

  /**
   * Purpose: Y axis color.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oY-AXIS-COLOR AS color NO-UNDO
    SET(INPUT poY-AXIS-COLOR AS color):
      setOptions("yAxis", "color", poY-AXIS-COLOR:getHex()).
      oY-AXIS-COLOR = poY-AXIS-COLOR.
    END SET.

  /**
   * Purpose: X axis color.
   * Notes:
   *
   */
  DEFINE PUBLIC PROPERTY oX-AXIS-COLOR AS color NO-UNDO
    SET(INPUT poX-AXIS-COLOR AS color):
      setOptions("xAxis", "color", poX-AXIS-COLOR:getHex()).
      oX-AXIS-COLOR = poX-AXIS-COLOR.
    END SET.


  CONSTRUCTOR PUBLIC c-kendochartadvanced(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont, po-ccontainer).
  END CONSTRUCTOR.

END CLASS.