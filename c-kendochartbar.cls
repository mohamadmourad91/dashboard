@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.c-kendochartbar.cls",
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

CLASS of1.cclasses.components.c-kendochartbar INHERITS c-kendochartsimple:
  CONSTRUCTOR PUBLIC c-kendochartbar(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont, po-ccontainer).
  END CONSTRUCTOR.

    /**
     * Purpose: Show vertical bars
     */
    DEFINE PUBLIC PROPERTY lVERTICAL AS LOGICAL NO-UNDO
        GET.
        SET(INPUT pl-Vertical AS LOGICAL):
            setOptions("seriesDefaults", "type", IF pl-Vertical THEN "column" ELSE "bar").
            lVERTICAL = pl-Vertical.
        END SET.

  /**
   * Purpose: Get the type of the chart.
   * Notes:
   *
   * @return The type
   */
  METHOD OVERRIDE PROTECTED CHARACTER getType(  ):
    RETURN "bar".
  END METHOD.
END CLASS.