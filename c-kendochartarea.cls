@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.c-kendochartarea.cls",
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
USING of1.cclasses.c-session.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendochartsimple.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS of1.cclasses.components.c-kendochartarea
    INHERITS c-kendochartsimple:
  CONSTRUCTOR PUBLIC c-kendochartarea(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont, po-ccontainer).
  END CONSTRUCTOR.

  /**
   * Purpose: Get the type of the chart.
   * Notes:
   *
   * @return The type
   */
  METHOD PROTECTED OVERRIDE CHARACTER getType():
    RETURN "area".
  END METHOD.
END CLASS.