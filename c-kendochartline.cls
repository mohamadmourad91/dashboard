@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.c-kendochartline.cls",
Documentation  =
"

",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).

USING Progress.Lang.*.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendochartsimple.

BLOCK-LEVEL ON ERROR UNDO, THROW.

CLASS of1.cclasses.components.c-kendochartline INHERITS c-kendochartsimple:
  CONSTRUCTOR PUBLIC c-kendochartline(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont, po-ccontainer).
  END CONSTRUCTOR.

  /**
   * Purpose: Get the type of the chart.
   * Notes:
   *
   * @return The type
   */
  METHOD PROTECTED OVERRIDE CHARACTER getType():
    RETURN "line".
  END METHOD.
END CLASS.