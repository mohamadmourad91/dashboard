&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v8r12 GUI
&ANALYZE-RESUME
/* Connected Databases
          basis            PROGRESS
*/
&Scoped-define WINDOW-NAME CURRENT-WINDOW

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DECLARATIONS B-table-Win 

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Update Information" B-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_pa_01.w */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS B-table-Win 
/*****************************************************************************/
/* @COPYRIGHT@                                                               */
/*                                                                           */
/*  Projekt....: proALPHA                                                    */
/*                                                                           */
/*  Name.......: i_bagr10.w                                                  */
/*  Bereich....: INFO/KERN                                                   */
/*                                                                           */
/*  erstellt am: 03.12.1998                                                  */
/*  Autor......: Werner Ernst                                                */
/*                                                                           */
/*  Version....: @PAVERSION@ vom @PADATE@/@PALASTAUTHOR@                     */
/*                                                                           */
/*---------------------------------------------------------------------------*/
/*  AUFGABE                                                                  */
/*---------------------------------------------------------------------------*/
/*                                                                           */
/*  Browser Info-Vertrieb/Einkauf Artikelgruppe in Kombination mit anderen   */
/*  Statistiken                                                              */
/*                                                                           */
/*---------------------------------------------------------------------------*/
/*  ARGUMENTE/PARAMETER                                                      */
/*---------------------------------------------------------------------------*/
/*                                                                           */
/*  Name                Art Funktion/Inhalt                                  */
/*  ------------------- --- ------------------------------------------------ */
/*---------------------------------------------------------------------------*/
/*  ÄNDERUNGSPROTOKOLL                                                       */
/*---------------------------------------------------------------------------*/
/* @FILEHISTORY@                                                             */
/*****************************************************************************/

/*----------------------------------------------------------------------     */
/*          This .W file was created with the Progress UIB.                  */
/*----------------------------------------------------------------------     */

/* Create an unnamed pool to store all the widgets created
     by this procedure. This is a good default which assures
     that this procedure's triggers and internal procedures
     will execute in this procedure's storage, and that proper
     cleanup will occur on deletion of the procedure. */

create widget-pool.

/*---------------------------------------------------------------------------*/
/* Definitionen                                                              */
/*---------------------------------------------------------------------------*/

/* KONSTANTEN ---------------------------------------------------------------*/
/* Systemkonstanten **********************************************************/

&GLOBAL-DEFINE pa-Autor             Werner Ernst
&GLOBAL-DEFINE pa-Version           @PAVERSION@
&GLOBAL-DEFINE pa-Datum             @PADATE@
&GLOBAL-DEFINE pa-Letzter           @PALASTAUTHOR@

&GLOBAL-DEFINE pa-GenVersion       UIB
&GLOBAL-DEFINE pa-ProgrammTyp      SmartBrowser
&GLOBAL-DEFINE pa-Template         adm/template/proc/dt_brw01.w
&GLOBAL-DEFINE pa-TemplateVersion  1.04
&GLOBAL-DEFINE pa-XBasisName       i_bagr10_w

/* lokale Konstanten *********************************************************/


/* EXTERNE DEFINITIONEN -----------------------------------------------------*/

{adm/template/incl/dt_brw00.df}


/* LOKALE OBJEKTE -----------------------------------------------------------*/
/* Variable ******************************************************************/
/*   Name               Funktion                                             */
/*   ------------------ ---------------------------------------------------- */
/*****************************************************************************/

define variable c_Schluessel_1   as character no-undo init ?.
define variable c_AuswArt        as character no-undo.
define variable c_Spaltencode    as character no-undo.

define variable d_Umsatz_Jahr    as decimal               no-undo.
define variable d_Umsatz_Monat   as decimal               no-undo.
define variable d_Umsatz_VorJahr as decimal               no-undo.

define variable key_hdl          as character no-undo.
define variable gcBezeichnung    as char format 'x(40)':U no-undo.

/* Buffer ********************************************************************/

/* Work-/Temp-Tables *********************************************************/

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE proALPHA-SmartBrowser
&Scoped-define DB-AWARE no

&Scoped-define ADM-SUPPORTED-LINKS Record-Source,Record-Target,Navigation-Target

/* Name of designated FRAME-NAME and/or first browse and/or first query */
&Scoped-define FRAME-NAME F-Main
&Scoped-define BROWSE-NAME br_table

/* Internal Tables (found by Frame, Query & Browse Queries)             */
&Scoped-define INTERNAL-TABLES IA_Statistik

/* Define KEY-PHRASE in case it is used by any query. */
&Scoped-define KEY-PHRASE TRUE

/* Definitions for BROWSE br_table                                      */
&Scoped-define FIELDS-IN-QUERY-br_table find-additional-records() @ IA_Statistik.Schluessel_2 gcBezeichnung d_Umsatz_Monat d_Umsatz_Jahr d_Umsatz_VorJahr IA_Statistik.Schluessel_1 {&{&PA-XBASISName}_C_BROWSEDISPLAY} {&{&PA-XBASISName}_U_BROWSEDISPLAY} {&{&PA-XBASISName}_Q_BROWSEDISPLAY} {&{&PA-XBASISNAME}_BROWSEDISPLAY} {&{&PA-XBASISName}_Y_BROWSEDISPLAY}
&Scoped-define ENABLED-FIELDS-IN-QUERY-br_table IA_Statistik.Schluessel_1
&Scoped-define ENABLED-TABLES-IN-QUERY-br_table IA_Statistik
&Scoped-define FIRST-ENABLED-TABLE-IN-QUERY-br_table IA_Statistik
&Scoped-define SELF-NAME br_table
&Scoped-define QUERY-STRING-br_table ~{&PA-VIRTUAL-INDEX-PHRASE} EACH IA_Statistik WHERE ~{&KEY-PHRASE} AND IA_Statistik.Firma = pa-firma AND IA_Statistik.SBM_ProfitCenter_ID = '':U AND IA_Statistik.AuswArt = c_AuswArt AND IA_Statistik.PeriodenTyp = 0 AND IA_Statistik.Jahr = 0 AND IA_Statistik.Periode = 0 AND IA_Statistik.Schluessel_1 = c_Schluessel_1 NO-LOCK ~{&SORTBY-PHRASE}
&Scoped-define OPEN-QUERY-br_table OPEN QUERY {&SELF-NAME} ~{&PA-VIRTUAL-INDEX-PHRASE} EACH IA_Statistik WHERE ~{&KEY-PHRASE} AND IA_Statistik.Firma = pa-firma AND IA_Statistik.SBM_ProfitCenter_ID = '':U AND IA_Statistik.AuswArt = c_AuswArt AND IA_Statistik.PeriodenTyp = 0 AND IA_Statistik.Jahr = 0 AND IA_Statistik.Periode = 0 AND IA_Statistik.Schluessel_1 = c_Schluessel_1 NO-LOCK ~{&SORTBY-PHRASE}.
&Scoped-define TABLES-IN-QUERY-br_table IA_Statistik
&Scoped-define FIRST-TABLE-IN-QUERY-br_table IA_Statistik


/* Definitions for FRAME F-Main                                         */

/* Standard List Definitions                                            */
&Scoped-Define ENABLED-OBJECTS br_table

/* Custom List Definitions                                              */
/* List-1,List-2,List-3,List-4,List-5,List-6                            */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Foreign Keys" B-table-Win _INLINE
/* Actions: ? adm/support/proc/keyedit.w ? ? ? */
/* STRUCTURED-DATA
<KEY-OBJECT>
&BROWSE-NAME
</KEY-OBJECT>
<FOREIGN-KEYS>
$STATKEY1||y|c_Schluessel_1||
$STATKEY2||y|basis.IA_Statistik.Schluessel_2||
Artikelgruppe||y|basis.S_ArtGruppe.Artikelgruppe||
SBM_ProfitCenter_Obj||y|basis.IA_Statistik.SBM_ProfitCenter_Obj||||||
</FOREIGN-KEYS>
<EXECUTING-CODE>
**************************
* Set attributes related to FOREIGN KEYS
*/
run set-attribute-list (
    'Keys-Accepted = ,
     Keys-External = ,
     Keys-Supplied = "$STATKEY1,$STATKEY2,Artikelgruppe,SBM_ProfitCenter_Obj"':U).

/* Tell the ADM to use the OPEN-QUERY-CASES. */
&Scoped-define OPEN-QUERY-CASES RUN dispatch ('open-query-cases':U).
/**************************
</EXECUTING-CODE> */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Advanced Query Options" B-table-Win _INLINE
/* Actions: ? adm/support/proc/advqedit.w ? ? ? */
/* STRUCTURED-DATA
<KEY-OBJECT>
&BROWSE-NAME
</KEY-OBJECT>
<SORTBY-OPTIONS>
Schluessel_2|y||basis.IA_Statistik.Schluessel_2|yes
</SORTBY-OPTIONS>
<SORTBY-RUN-CODE>
************************
* Set attributes related to SORTBY-OPTIONS */
run set-attribute-list (
    'SortBy-Options = "Schluessel_2",
     SortBy-Case = Schluessel_2':U).

/* Tell the ADM to use the OPEN-QUERY-CASES. */
&Scoped-define OPEN-QUERY-CASES run dispatch ('open-query-cases':U).

/* set up order-direction */
&Scoped-define PA-DESCENDING-SORT NO
run set-attribute-list ('pa-SortDirectionChangeEnabled=yes':U).
/************************
</SORTBY-RUN-CODE>
<FILTER-ATTRIBUTES>
</FILTER-ATTRIBUTES> */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Find Builder" B-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_fin00.p */
/* STRUCTURED-DATA
<ADDITIONAL-INFORMATION EDITABLE></ADDITIONAL-INFORMATION EDITABLE>

<GET-OFFSET-INFO>
IA_Statistik.Schluessel_2,IA_Statistik.Schluessel_2|Jahr
</GET-OFFSET-INFO>
<FIND-STATEMENT>
********/
&GLOBAL-DEFINE FIND-STATEMENT ~
case pa-sortby-case: ~
  when 'Schluessel_2':U then ~
    find ~{&FIND-OPTION} IA_Statistik ~
      where IA_Statistik.Firma = pa-firma ~
      &IF DEFINED(OFFSET-VALUE) > 0 &THEN ~
        and IA_Statistik.Schluessel_2 ~{&OFFSET-COMPARE} ~{&OFFSET-VALUE} ~
      &ENDIF ~
   and IA_Statistik.SBM_ProfitCenter_ID = '':U ~
   and IA_Statistik.AuswArt = c_AuswArt ~
   and IA_Statistik.PeriodenTyp = 0 ~
   and IA_Statistik.Jahr = 0 ~
   and IA_Statistik.Periode = 0 ~
   and IA_Statistik.Schluessel_1 = c_Schluessel_1 ~
      use-index Jahr ~
      no-lock no-error. ~
  {&{&PA-XBASISNAME}_C_FindStatement} ~
  {&{&PA-XBASISNAME}_U_FindStatement} ~
  {&{&PA-XBASISNAME}_Q_FindStatement} ~
  {&{&PA-XBASISNAME}_FindStatement} ~
  {&{&PA-XBASISNAME}_Y_FindStatement} ~
  ~{adm/template/incl/dt_vbs13.if &ippSortCaseName = "pa-sortby-case"}~
  end case.
&SCOP INTERNAL-TABLES {&INTERNAL-TABLES} S_ArtGruppe S_ArtGruppeSpr
/********
</FIND-STATEMENT>  */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Find-Trigger" B-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? ? */

function find-additional-records returns character ( ) :

if available IA_Statistik then do:

  assign
    d_Umsatz_Jahr    = 0
    d_Umsatz_Monat   = 0
    d_Umsatz_VorJahr = 0
    gcBezeichnung    = '':U
    .

  find S_ArtGruppe
    where S_ArtGruppe.firma = {firma/sartgrp.fir pa-Firma}
      and S_ArtGruppe.Artikelgruppe = IA_Statistik.Schluessel_2
    no-lock no-error.

  if available S_ArtGruppe then do:

    {adm/incl/d__spr00.if
      &Tabelle  = "S_ArtGruppeSpr"
      &SelektOf = "of S_ArtGruppe"
      &no-error = "no-error"
    }

    if available S_ArtGruppeSpr then
      gcBezeichnung = S_ArtGruppeSpr.Bezeichnung.

  end.

  /*-------------------------------------------------------------------------*/
  /* lade Umsätze                                                            */
  /*-------------------------------------------------------------------------*/

  info.aus.cls.IACStatisticsSvc:prpoInstance:MonthYearPrevYearInfo(c_AuswArt,
                                                                   IA_Statistik.Schluessel_1,
                                                                   IA_Statistik.Schluessel_2,
                                                                   year(today),
                                                                   month(today),
                                                                   c_SpaltenCode,
                                                                   output d_Umsatz_Monat,
                                                                   output d_Umsatz_Jahr,
                                                                   output d_Umsatz_VorJahr).

  {&{&PA-XBASISName}_C_FIND-TRIGGER_FIND}
  {&{&PA-XBASISName}_U_FIND-TRIGGER_FIND}
  {&{&PA-XBASISName}_Q_FIND-TRIGGER_FIND}
  {&{&PA-XBASISNAME}_FIND-TRIGGER_FIND}
  {&{&PA-XBASISName}_Y_FIND-TRIGGER_FIND}

  return IA_Statistik.Schluessel_2.
end.

else do:

  {&{&PA-XBASISName}_C_FIND-TRIGGER_RELEASE}
  {&{&PA-XBASISName}_U_FIND-TRIGGER_RELEASE}
  {&{&PA-XBASISName}_Q_FIND-TRIGGER_RELEASE}
  {&{&PA-XBASISNAME}_FIND-TRIGGER_RELEASE}
  {&{&PA-XBASISName}_Y_FIND-TRIGGER_RELEASE}

  return ?.
end.

end function.

&SCOP PA-FIND-DUMMY define variable pa-find-dummy as character no-undo.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Window Title" B-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_ttl00.p */
/* STRUCTURED-DATA
<TITLE-CODE EDITABLE>
c_Schluessel_1
</TITLE-CODE EDITABLE>
<CONSTANTS>
**/
&SCOP PA-TITLE-CODE ~
c_Schluessel_1
/**
</CONSTANTS>  */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Skin Client Support" B-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_skc00.p */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */


/* Definitions of the field level widgets                               */
/* Query definitions                                                    */
&ANALYZE-SUSPEND
DEFINE QUERY br_table FOR
      &IF defined(PA-CHECK-BROWSE-CONFIGURATION-SUPPORT) &THEN
        &IF {&PA-CHECK-BROWSE-CONFIGURATION-SUPPORT} &THEN
        DBT_VirtualIndex,
        &ENDIF
      &ENDIF
      IA_Statistik SCROLLING.
&ANALYZE-RESUME

/* Browse definitions                                                   */
DEFINE BROWSE br_table
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _DISPLAY-FIELDS br_table B-table-Win _FREEFORM
  QUERY br_table NO-LOCK DISPLAY
      find-additional-records() @ IA_Statistik.Schluessel_2 column-label 'TGr':L6
      gcBezeichnung                   column-label 'Bezeichnung':L30
      d_Umsatz_Monat                  column-label 'Umsatz Monat':R12
      d_Umsatz_Jahr                   column-label 'Umsatz Jahr':R12
      d_Umsatz_VorJahr                column-label 'Umsatz VJahr':R12
      IA_Statistik.Schluessel_1
      {&{&PA-XBASISName}_C_BROWSEDISPLAY}
      {&{&PA-XBASISName}_U_BROWSEDISPLAY}
      {&{&PA-XBASISName}_Q_BROWSEDISPLAY}
      {&{&PA-XBASISNAME}_BROWSEDISPLAY}
      {&{&PA-XBASISName}_Y_BROWSEDISPLAY}
    ENABLE IA_Statistik.Schluessel_1
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME
    WITH NO-ASSIGN SEPARATORS SIZE 101 BY 14.04.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME F-Main
     br_table AT ROW 1 COL 1
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY
         SIDE-LABELS NO-UNDERLINE THREE-D
         AT COL 1 ROW 1 SCROLLABLE.


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: proALPHA-SmartBrowser
   Allow: Basic,Browse
   Frames: 1
   Add Fields to: External-Tables
   Other Settings: PERSISTENT-ONLY
 */

/* This procedure should always be RUN PERSISTENT.  Report the error,  */
/* then cleanup and return.                                            */
IF NOT THIS-PROCEDURE:PERSISTENT THEN DO:
  MESSAGE "{&FILE-NAME} should only be RUN PERSISTENT.":U
          VIEW-AS ALERT-BOX ERROR BUTTONS OK.
  RETURN.
END.

&ANALYZE-RESUME _END-PROCEDURE-SETTINGS

/* *************************  Create Window  ************************** */

&ANALYZE-SUSPEND _CREATE-WINDOW
/* DESIGN Window definition (used by the UIB)
  CREATE WINDOW B-table-Win ASSIGN
         HEIGHT             = 14.04
         WIDTH              = 102.
/* END WINDOW DEFINITION */
                                                                        */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _INCLUDED-LIB B-table-Win 
/* ************************* Included-Libraries *********************** */

{adm/method/incl/dm_brw01.lib}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME




/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR WINDOW B-table-Win
  NOT-VISIBLE,,RUN-PERSISTENT                                           */
/* SETTINGS FOR FRAME F-Main
   NOT-VISIBLE FRAME-NAME Size-to-Fit                                   */
/* BROWSE-TAB br_table 1 F-Main */
ASSIGN
       FRAME F-Main:SCROLLABLE       = FALSE
       FRAME F-Main:HIDDEN           = TRUE.

/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK BROWSE br_table
/* Query rebuild information for BROWSE br_table
     _START_FREEFORM
OPEN QUERY {&SELF-NAME} FOR EACH IA_Statistik WHERE ~{&KEY-PHRASE}
  AND IA_Statistik.Firma               = pa-firma
  AND IA_Statistik.SBM_ProfitCenter_ID = '':U
  AND IA_Statistik.AuswArt             = c_AuswArt
  AND IA_Statistik.PeriodenTyp         = 0
  AND IA_Statistik.Jahr                = 0
  AND IA_Statistik.Periode             = 0
  AND IA_Statistik.Schluessel_1        = c_Schluessel_1 NO-LOCK
  ~{&SORTBY-PHRASE}.
     _END_FREEFORM
     _Options          = "NO-LOCK KEY-PHRASE SORTBY-PHRASE"
     _Where[1]         = "basis.IA_Statistik.Firma = pa-firma
 AND basis.IA_Statistik.AuswArt = c_AuswArt
 AND basis.IA_Statistik.PeriodenTyp = 0
 AND basis.IA_Statistik.Jahr = 0
 AND basis.IA_Statistik.Periode = 0
 AND basis.IA_Statistik.Schluessel_1 = c_Schluessel_1"
     _Query            is NOT OPENED
*/  /* BROWSE br_table */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME F-Main
/* Query rebuild information for FRAME F-Main
     _Options          = "NO-LOCK"
     _Query            is NOT OPENED
*/  /* FRAME F-Main */
&ANALYZE-RESUME





/* ************************  Control Triggers  ************************ */

&Scoped-define BROWSE-NAME br_table
&Scoped-define SELF-NAME br_table
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL br_table B-table-Win
ON ROW-DISPLAY OF br_table IN FRAME F-Main
DO:

  /* For totals use a large format without decimal places. */

  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_ROW-DISPLAY_OF_br_table"}

  assign
    {adm/incl/d__bcf00.if
       &BrowseCellColumn = "d_Umsatz_Jahr"
       &ToFormat         = "entry(1,{&pa_SumFormat},{&PA-DELIMITER4})"
       &WithFrame        = "in browse {&BROWSE-NAME}"}
    {adm/incl/d__bcf00.if
       &BrowseCellColumn = "d_Umsatz_Monat"
       &ToFormat         = "entry(1,{&pa_SumFormat},{&PA-DELIMITER4})"
       &WithFrame        = "in browse {&BROWSE-NAME}"}
    {adm/incl/d__bcf00.if
       &BrowseCellColumn = "d_Umsatz_VorJahr"
       &ToFormat         = "entry(1,{&pa_SumFormat},{&PA-DELIMITER4})"
       &WithFrame        = "in browse {&BROWSE-NAME}"}
    .

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_ROW-DISPLAY_OF_br_table"}
END.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK B-table-Win 


/* ***************************  Main Block  *************************** */

{adm/template/incl/dt_brw00.i}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE adm-open-query-cases B-table-Win  adm/support/proc/ds_opn00.p
PROCEDURE adm-open-query-cases :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Opens different cases of the query based on attributes such as the         */
/* 'Key-Name', or 'SortBy-Case'                                               */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* <none>                                                                     */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Initialize                                                                 */

{adm/template/incl/dt_opn00.if}

/* no "keys-accepted" supported by this procedure                             */

/* Open Query                                                                 */

case pa-sortby-case:
  when 'Schluessel_2':U then
    if pa-DescendingSortOrder then
      &IF "{&PA-USE-INDEX-IN-QUERY}":U = "1":U &THEN
        &SCOP SORTBY-PHRASE use-index Jahr ~{&PA-VIRTUAL-INDEX-DUMMY-SORTBY-PHRASE-DESC} BY IA_Statistik.Firma DESCENDING BY IA_Statistik.SBM_ProfitCenter_ID DESCENDING BY IA_Statistik.AuswArt DESCENDING BY IA_Statistik.PeriodenTyp DESCENDING BY IA_Statistik.Jahr DESCENDING BY IA_Statistik.Periode DESCENDING BY IA_Statistik.Schluessel_1 DESCENDING BY IA_Statistik.Schluessel_2 DESCENDING
      &ELSE
        &SCOP SORTBY-PHRASE ~{&PA-VIRTUAL-INDEX-DUMMY-SORTBY-PHRASE-DESC} BY IA_Statistik.Firma DESCENDING BY IA_Statistik.SBM_ProfitCenter_ID DESCENDING BY IA_Statistik.AuswArt DESCENDING BY IA_Statistik.PeriodenTyp DESCENDING BY IA_Statistik.Jahr DESCENDING BY IA_Statistik.Periode DESCENDING BY IA_Statistik.Schluessel_1 DESCENDING BY IA_Statistik.Schluessel_2 DESCENDING
      &ENDIF
    &SCOP KEY-PHRASE IA_Statistik.Schluessel_2 {&PA-OFFSET-COMPARE-GE-DESC} c_offset-value {&PA-FILTER-PHRASE}
    if c_offset-value <> ? then
      {&OPEN-QUERY-{&BROWSE-NAME}}
    &SCOP KEY-PHRASE true {&PA-FILTER-PHRASE}
      else
        {&OPEN-QUERY-{&BROWSE-NAME}}

    else
      &IF "{&PA-USE-INDEX-IN-QUERY}":U = "1":U &THEN
        &SCOP SORTBY-PHRASE use-index Jahr ~{&PA-VIRTUAL-INDEX-DUMMY-SORTBY-PHRASE} BY IA_Statistik.Firma BY IA_Statistik.SBM_ProfitCenter_ID BY IA_Statistik.AuswArt BY IA_Statistik.PeriodenTyp BY IA_Statistik.Jahr BY IA_Statistik.Periode BY IA_Statistik.Schluessel_1 BY IA_Statistik.Schluessel_2
      &ELSE
        &SCOP SORTBY-PHRASE ~{&PA-VIRTUAL-INDEX-DUMMY-SORTBY-PHRASE} BY IA_Statistik.Firma BY IA_Statistik.SBM_ProfitCenter_ID BY IA_Statistik.AuswArt BY IA_Statistik.PeriodenTyp BY IA_Statistik.Jahr BY IA_Statistik.Periode BY IA_Statistik.Schluessel_1 BY IA_Statistik.Schluessel_2
      &ENDIF
      &SCOP KEY-PHRASE IA_Statistik.Schluessel_2 {&PA-OFFSET-COMPARE-GE-ASC} c_offset-value {&PA-FILTER-PHRASE}
      if c_offset-value <> ? then
        {&OPEN-QUERY-{&BROWSE-NAME}}
      &SCOP KEY-PHRASE true {&PA-FILTER-PHRASE}
      else
        {&OPEN-QUERY-{&BROWSE-NAME}}

  {&{&PA-XBASISNAME}_C_OpenQueryCases}
  {&{&PA-XBASISNAME}_U_OpenQueryCases}
  {&{&PA-XBASISNAME}_Q_OpenQueryCases}
  {&{&PA-XBASISNAME}_OpenQueryCases}
  {&{&PA-XBASISNAME}_Y_OpenQueryCases}

  {&{&PA-XBASISNAME}_C_OpenQueryCases_Sort}
  {&{&PA-XBASISNAME}_U_OpenQueryCases_Sort}
  {&{&PA-XBASISNAME}_Q_OpenQueryCases_Sort}
  {&{&PA-XBASISNAME}_OpenQueryCases_Sort}
  {&{&PA-XBASISNAME}_Y_OpenQueryCases_Sort}

  otherwise
    {adm/template/incl/dt_vbs10.if
      &ippSortCaseName = "pa-sortby-case"
      &ippOffsetValue  = "c_offset-value"
    }

end case.

return.

end procedure. /* adm-open-query-cases */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE adm-row-available B-table-Win  adm/support/proc/ds_rec00.p
PROCEDURE adm-row-available :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Dispatched to this procedure when the Record-Source has a new row          */
/* available.  This procedure tries to get the new row (or foreign keys)      */
/* from the  Record-Source and process it.                                    */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* <none>                                                                     */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Define variables needed by this internal procedure.                        */

{adm/template/incl/row-head.i}


/* Process the newly available records (i.e. display fields, open queries,    */
/* and/or pass records on to any RECORD-TARGETS).                             */

{adm/template/incl/row-end.i}

end procedure. /* adm-row-available */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE getQueryAttribute B-table-Win  adm/support/proc/ds_qat00.p
procedure getQueryAttribute :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* return query attribute as requested by parameter                           */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/* This procedure is generated by the app builder.                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* pcAttribute          name of requested attribute                           */
/*                                                                            */
/*----------------------------------------------------------------------------*/

define input  parameter pcAttribute as character no-undo.

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

case pcAttribute:

  when 'c_AuswArt':U then
    return c_AuswArt.

  when 'c_Schluessel_1':U then
    return c_Schluessel_1.

  otherwise
    return ?.

end case.

end procedure. /* getQueryAttribute */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE local-initialize B-table-Win 
PROCEDURE local-initialize :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Super Override                                                             */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* <none>                                                                     */
/*                                                                            */
/* Examples ------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/


/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

  /* Code placed here will execute PRIOR to standard behavior. */

  define variable c_tmp as character no-undo.

  if not {fn pa_lUISvcIsInDesignMode} then
  do:

    run get-link-handle in adm-broker-hdl (this-procedure,
                                         'container-source':U,
                                          output c_tmp).

    if num-entries(c_tmp) > 1
      or not valid-handle(widget-handle(c_tmp)) then
      return 'ADM-ERROR':U.

    run get-attribute in widget-handle(c_tmp) ('AuswArt':U).

    c_AuswArt = return-value.

    run get-attribute in widget-handle(c_tmp) ('Spaltencode':U).

    /* Da das Attribut noch nicht von allen Vertriebscontainern  */
    /* gesetzt wird und bisher hart VKGES genommen wurde, geschieht */
    /* dies immer wenn nicht explizit EKGES eingegeben wurde     */

    c_Spaltencode = (if return-value = 'EKGES':U then
                       return-value
                     else
                       'VKGES':U).

  end.

  /* Dispatch standard ADM method.                             */
  run dispatch in this-procedure ( 'initialize':U ) .

  /* Code placed here will execute AFTER standard behavior.    */

end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE local-row-available B-table-Win 
PROCEDURE local-row-available :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Super Override                                                             */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* <none>                                                                     */
/*                                                                            */
/* Examples ------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/


/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

  run get-link-handle in adm-broker-hdl (this-procedure,
                                        'record-source':U,
                                         output key_hdl).

  if num-entries(key_hdl) > 1
    or not valid-handle(widget-handle(key_hdl)) then
    return 'ADM-ERROR':U.

  run send-key in widget-handle(key_hdl) ('$STATKEY1':U,
                                          output c_Schluessel_1)
                                          no-error.

  run dispatch in this-procedure ('open-query':U).

  run request in adm-broker-hdl (this-procedure,'container-source':U,'set-window-title':U).


end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE read-current-offset B-table-Win  adm/support/proc/ds_fin02.p
PROCEDURE read-current-offset :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Get back current key-value                                                 */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* pcField: name of requested field                                           */
/*                                                                            */
/*----------------------------------------------------------------------------*/

define input parameter pcField as char no-undo.

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

if available IA_Statistik then

  case pcField:

    when 'Schluessel_2':U then
      return IA_Statistik.Schluessel_2.

    {&{&PA-XBASISNAME}_C_CurrentOffset}
    {&{&PA-XBASISNAME}_U_CurrentOffset}
    {&{&PA-XBASISNAME}_Q_CurrentOffset}
    {&{&PA-XBASISNAME}_CurrentOffset}
    {&{&PA-XBASISNAME}_Y_CurrentOffset}

    otherwise
      {adm/template/incl/dt_vbs12.if &ippSortCaseName = "pcField"}

  end case.

return ?.
end procedure. /* read-current-offset */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE send-key B-table-Win  adm/support/proc/_key-snd.p
PROCEDURE send-key :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Sends a requested KEY value back to the calling SmartObject                */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* see adm/template/sndkytop.i                                                */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Define variables needed by this internal procedure.                        */

{adm/template/incl/sndkytop.i}

/* Return the key value associated with each key case.                        */

{adm/template/incl/sndkycas.i "$STATKEY1" " " "c_Schluessel_1" " "}
{adm/template/incl/sndkycas.i "$STATKEY2" "IA_Statistik" "Schluessel_2" " "}
{adm/template/incl/sndkycas.i "Artikelgruppe" "S_ArtGruppe" "Artikelgruppe" " "}
{adm/template/incl/sndkycas.i "SBM_ProfitCenter_Obj" "IA_Statistik" "SBM_ProfitCenter_Obj" " "}

/* Close the CASE statement and end the procedure.                            */

{adm/template/incl/sndkyend.i}

end procedure. /* send-key */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE send-records B-table-Win  adm/support/proc/ds_rec01.p
PROCEDURE send-records :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Send record ROWID's for all tables used by this file.                      */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* see template/incl/snd-head.i                                               */
/*                                                                            */
/*----------------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Define variables needed by this internal procedure.                        */

{adm/template/incl/snd-head.i}

/* For each requested table, put it's ROWID in the output list.               */

{adm/template/incl/snd-list.i "IA_Statistik"}
{adm/template/incl/snd-list.i "S_ArtGruppe"}
{adm/template/incl/snd-list.i "S_ArtGruppeSpr"}

/* Deal with any unexpected table requests before closing.                    */

{adm/template/incl/snd-end.i}

end procedure. /* send-records */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE state-changed B-table-Win 
PROCEDURE state-changed :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Handle state-changed messages                                              */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* p-issuer-hdl   Handle of calling object                                    */
/* p-state        new state                                                   */
/*                                                                            */
/* Examples ------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/*----------------------------------------------------------------------------*/

define input        parameter p-issuer-hdl as handle        no-undo.
define input        parameter p-state      as character     no-undo.

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

  case p-state:
      /* Object instance CASEs can go here to replace standard behavior
         or add new cases. */
    {adm/template/incl/dt_brw00.if}
  end case.
end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

