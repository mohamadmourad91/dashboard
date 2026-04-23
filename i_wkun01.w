&ANALYZE-SUSPEND _VERSION-NUMBER UIB_v8r12 GUI ADM1
&ANALYZE-RESUME
/* Connected Databases
          basis            PROGRESS
*/
&Scoped-define WINDOW-NAME CURRENT-WINDOW

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DECLARATIONS V-table-Win 

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Update Information" V-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_pa_01.w */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _DEFINITIONS V-table-Win 
/*****************************************************************************/
/* @COPYRIGHT@                                                               */
/*                                                                           */
/*  Projekt....: proALPHA                                                    */
/*                                                                           */
/*  Name.......: i_wkun01.w                                                  */
/*  Bereich....: INFO/KERN                                                   */
/*                                                                           */
/*  erstellt am: 29.01.2001                                                  */
/*  Autor......: Michael Schmidt                                             */
/*                                                                           */
/*  Version....: @PAVERSION@ vom @PADATE@/@PALASTAUTHOR@                     */
/*                                                                           */
/*---------------------------------------------------------------------------*/
/*  AUFGABE                                                                  */
/*---------------------------------------------------------------------------*/
/*                                                                           */
/*  Viewer zu Bewertung Kunde                                                */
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

CREATE WIDGET-POOL.

/*---------------------------------------------------------------------------*/
/* Definitionen                                                              */
/*---------------------------------------------------------------------------*/

/* KONSTANTEN ---------------------------------------------------------------*/
/* Systemkonstanten **********************************************************/

&GLOBAL-DEFINE pa-Autor             Michael Schmidt
&GLOBAL-DEFINE pa-Version           @PAVERSION@
&GLOBAL-DEFINE pa-Datum             @PADATE@
&GLOBAL-DEFINE pa-Letzter           @PALASTAUTHOR@

&GLOBAL-DEFINE pa-GenVersion       UIB
&GLOBAL-DEFINE pa-ProgrammTyp      SmartViewer
&GLOBAL-DEFINE pa-Template         adm/template/proc/dt_viw00.w
&GLOBAL-DEFINE pa-TemplateVersion  1.10
&GLOBAL-DEFINE pa-XBasisName       i_wkun01_w

/* lokale Konstanten *********************************************************/

&Scoped-define EXCLUDE-betraege_ermitteln   yes

/* EXTERNE DEFINITIONEN -----------------------------------------------------*/

{adm/template/incl/dt_viw00.df}


/* LOKALE OBJEKTE -----------------------------------------------------------*/
/* Variable ******************************************************************/
/*   Name               Funktion                                             */
/*   ------------------ ---------------------------------------------------- */
/*****************************************************************************/

define variable gtDateOfFYSAct    as date     no-undo. /* Start date actual fiscal year    */
define variable gtDateOfFYSPre    as date     no-undo. /* Start date year before           */

define variable giCalYearFromAct  as integer  no-undo. /* Start year actual space of time  */
define variable giCalYearToAct    as integer  no-undo. /* Last  year actual space of time  */
define variable giCalYearFromPre  as integer  no-undo. /* Start year space of time before  */
define variable giCalYearToPre    as integer  no-undo. /* Last  year space of time before  */

define variable giMonthFromAct    as integer  no-undo. /* Start month actual space of time */
define variable giMonthToAct      as integer  no-undo. /* Last  month actual space of time */
define variable giMonthFromPre    as integer  no-undo. /* Start month space of time before */
define variable giMonthToPre      as integer  no-undo. /* Last  month space of time before */

/* Include library here, because the UIB-Block 'Included-Libraries' may      */
/* not be modified manually.                                                 */

&IF LOOKUP("F_":U,"{&PA-MODULE}":U) > 0 &THEN
  {fibu/incl/f__kzs01.lib}
&ENDIF

/* Buffer ********************************************************************/

/* Work-/Temp-Tables *********************************************************/

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-PREPROCESSOR-BLOCK

/* ********************  Preprocessor Definitions  ******************** */

&Scoped-define PROCEDURE-TYPE SmartViewer
&Scoped-define DB-AWARE no

&Scoped-define ADM-SUPPORTED-LINKS Record-Source,Record-Target,TableIO-Target

/* Name of designated FRAME-NAME and/or first browse and/or first query */
&Scoped-define FRAME-NAME F-Main

/* External Tables                                                      */
&Scoped-define EXTERNAL-TABLES S_Adresse S_Kunde
&Scoped-define FIRST-EXTERNAL-TABLE S_Adresse


/* Need to scope the external tables to this procedure                  */
DEFINE QUERY external_tables FOR S_Adresse, S_Kunde.
/* Standard List Definitions                                            */
&Scoped-Define DISPLAYED-OBJECTS giAussenstandsdauer gdRohertrag_J ~
gdAuftragswert_J giAnzAngebot_J giAnzAuftrag_J giAnzLS_J giAnzRE_J ~
giAnzGut_J giAnzMahn_J gcTage gdRohertrag_VJ gdAuftragswert_VJ ~
giAnzAngebot_VJ giAnzAuftrag_VJ giAnzLS_VJ giAnzRE_VJ giAnzGut_VJ ~
giAnzMahn_VJ gcWEBez_1 gcWEBez_2

/* Custom List Definitions                                              */
/* PA-CREATE-FIELDS,ADM-ASSIGN-FIELDS,List-3,PA-UPDATE-VARS,PA-PROMPT-FIELDS,PA-SEARCH-FIELDS */

/* _UIB-PREPROCESSOR-BLOCK-END */
&ANALYZE-RESUME


&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Konfiguration" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_viw06.w ? ? ? */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "InfoFields" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_inf01.p */
/* STRUCTURED-DATA
<Build-Information>
1.02
</Build-Information>
<Constants></Constants>
<InfoFields></InfoFields> */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Dynamic InfoFields" V-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_viw09.p */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Update Support" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_viw00.p */
/* STRUCTURED-DATA
<ADDITIONAL-INFORMATION EDITABLE></ADDITIONAL-INFORMATION EDITABLE>

<CONSTANTS></CONSTANTS> */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Search Support" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_viw03.p */
/* STRUCTURED-DATA
<BUILD-INFORMATION>
1.09
</BUILD-INFORMATION>
<STATEMENTS>
*****/

/*****
</STATEMENTS> */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Foreign Keys" V-table-Win _INLINE
/* Actions: ? adm/support/proc/keyedit.w ? ? ? */
/* STRUCTURED-DATA
<KEY-OBJECT>
THIS-PROCEDURE
</KEY-OBJECT>
<FOREIGN-KEYS>
Kunde||y|Basis.S_Kunde.Kunde|||||
S_Adresse_Obj||y|Basis.S_Adresse.S_Adresse_Obj||||||
S_Kunde_Obj||y|Basis.S_Kunde.S_Kunde_Obj||||||
Dunning_S_Adresse_Obj||y|Basis.S_Kunde.Dunning_S_Adresse_Obj||||||
</FOREIGN-KEYS>
<EXECUTING-CODE>
**************************
* Set attributes related to FOREIGN KEYS
*/
RUN set-attribute-list (
    'Keys-Accepted = ,
     Keys-External = ,
     Keys-Supplied = "Kunde,S_Adresse_Obj,S_Kunde_Obj,Dunning_S_Adresse_Obj"':U).
/**************************
</EXECUTING-CODE> */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "InfoTables" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_tbl01.p */
/* STRUCTURED-DATA
<CONSTANTS></CONSTANTS>
<BUILD-INFORMATION>
1.01
</BUILD-INFORMATION>
<TABLES></TABLES>
<ADDITIONAL-INFORMATION EDITABLE></ADDITIONAL-INFORMATION EDITABLE> */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Window Title" V-table-Win _INLINE
/* Actions: ? adm/support/proc/ds_sma00.w ? ? adm/support/proc/ds_ttl00.p */
/* STRUCTURED-DATA
<TITLE-CODE EDITABLE>
'':U
 + 'Kunde':T20
 + ' ':U
 + (if available S_Kunde then
      string(S_Kunde.Kunde)
    else
      '':U)
</TITLE-CODE EDITABLE>
<CONSTANTS>
**/
&SCOP PA-TITLE-CODE ~
'':U ~
 + 'Kunde':T20 ~
 + ' ':U ~
 + (if available S_Kunde then ~
      string(S_Kunde.Kunde) ~
    else ~
      '':U)
/**
</CONSTANTS>  */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Skin Client Support" V-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_skc00.p */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */


/* Definitions of the field level widgets                               */
DEFINE VARIABLE gcTage AS CHARACTER FORMAT "X(20)":U 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gcWEBez_1 AS CHARACTER FORMAT "X(6)":U 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gcWEBez_2 AS CHARACTER FORMAT "X(6)":U 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gdAuftragswert_J AS DECIMAL FORMAT "z,zzz,zzz,zz9-":U INITIAL 0 
     LABEL "Auftragswert J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdAuftragswert_VJ AS DECIMAL FORMAT "z,zzz,zzz,zz9-":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdRohertrag_J AS DECIMAL FORMAT "z,zzz,zzz,zz9-":U INITIAL 0 
     LABEL "Rohertrag J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdRohertrag_VJ AS DECIMAL FORMAT "z,zzz,zzz,zz9-":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzAngebot_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz Ang J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzAngebot_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzAuftrag_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz Auf J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzAuftrag_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzGut_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz Gu J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzGut_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzLS_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz LS J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzLS_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzMahn_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz Mahn J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzMahn_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzRE_J AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Anz Re J/VJ":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAnzRE_VJ AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE giAussenstandsdauer AS INTEGER FORMAT "zzzzzzzzzzzz9":U INITIAL 0 
     LABEL "Außenstandsdauer":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME F-Main
     giAussenstandsdauer AT ROW 1 COL 21 COLON-ALIGNED
     gdRohertrag_J AT ROW 2.5 COL 21 COLON-ALIGNED
     gdAuftragswert_J AT ROW 3.5 COL 21 COLON-ALIGNED
     giAnzAngebot_J AT ROW 5 COL 21 COLON-ALIGNED
     giAnzAuftrag_J AT ROW 6 COL 21 COLON-ALIGNED
     giAnzLS_J AT ROW 7 COL 21 COLON-ALIGNED
     giAnzRE_J AT ROW 8 COL 21 COLON-ALIGNED
     giAnzGut_J AT ROW 9 COL 21 COLON-ALIGNED
     giAnzMahn_J AT ROW 10 COL 21 COLON-ALIGNED
     gcTage AT ROW 1 COL 42 COLON-ALIGNED NO-LABEL
     gdRohertrag_VJ AT ROW 2.5 COL 42 COLON-ALIGNED NO-LABEL
     gdAuftragswert_VJ AT ROW 3.5 COL 42 COLON-ALIGNED NO-LABEL
     giAnzAngebot_VJ AT ROW 5 COL 42 COLON-ALIGNED NO-LABEL
     giAnzAuftrag_VJ AT ROW 6 COL 42 COLON-ALIGNED NO-LABEL
     giAnzLS_VJ AT ROW 7 COL 42 COLON-ALIGNED NO-LABEL
     giAnzRE_VJ AT ROW 8 COL 42 COLON-ALIGNED NO-LABEL
     giAnzGut_VJ AT ROW 9 COL 42 COLON-ALIGNED NO-LABEL
     giAnzMahn_VJ AT ROW 10 COL 42 COLON-ALIGNED NO-LABEL
     gcWEBez_1 AT ROW 2.5 COL 62 COLON-ALIGNED NO-LABEL
     gcWEBez_2 AT ROW 3.5 COL 62 COLON-ALIGNED NO-LABEL
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY
         SIDE-LABELS NO-UNDERLINE THREE-D
         AT COL 1 ROW 1 SCROLLABLE .


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: SmartViewer
   External Tables: Basis.S_Adresse,Basis.S_Kunde
   Allow: Basic,DB-Fields
   Frames: 1
   Add Fields to: EXTERNAL-TABLES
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
  CREATE WINDOW V-table-Win ASSIGN
         HEIGHT             = 11.63
         WIDTH              = 77.33.
/* END WINDOW DEFINITION */
                                                                        */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _INCLUDED-LIB V-table-Win 
/* ************************* Included-Libraries *********************** */


{adm/method/incl/dm_viw01.lib}

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME




/* ***********  Runtime Attributes and AppBuilder Settings  *********** */

&ANALYZE-SUSPEND _RUN-TIME-ATTRIBUTES
/* SETTINGS FOR WINDOW V-table-Win
  VISIBLE,,RUN-PERSISTENT                                               */
/* SETTINGS FOR FRAME F-Main
   NOT-VISIBLE FRAME-NAME Size-to-Fit L-To-R,COLUMNS                    */
ASSIGN
       FRAME F-Main:SCROLLABLE       = FALSE
       FRAME F-Main:HIDDEN           = TRUE.

/* SETTINGS FOR FILL-IN gcTage IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcWEBez_1 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcWEBez_2 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdAuftragswert_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdAuftragswert_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdRohertrag_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdRohertrag_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzAngebot_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzAngebot_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzAuftrag_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzAuftrag_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzGut_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzGut_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzLS_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzLS_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzMahn_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzMahn_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzRE_J IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAnzRE_VJ IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN giAussenstandsdauer IN FRAME F-Main
   NO-ENABLE                                                            */
/* _RUN-TIME-ATTRIBUTES-END */
&ANALYZE-RESUME


/* Setting information for Queries and Browse Widgets fields            */

&ANALYZE-SUSPEND _QUERY-BLOCK FRAME F-Main
/* Query rebuild information for FRAME F-Main
     _Options          = "NO-LOCK"
     _Query            is NOT OPENED
*/  /* FRAME F-Main */
&ANALYZE-RESUME




&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK V-table-Win 


/* ***************************  Main Block  *************************** */

  &IF DEFINED(UIB_IS_RUNNING) <> 0 &THEN
    RUN dispatch IN THIS-PROCEDURE ('initialize':U).
  &ENDIF

  /************************ INTERNAL PROCEDURES ********************/

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* **********************  Internal Procedures  *********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE adm-row-available V-table-Win  adm/support/proc/ds_rec00.p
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

/* Create a list of all the tables that we need to get.                       */

{adm/template/incl/row-list.i "S_Adresse"}
{adm/template/incl/row-list.i "S_Kunde"}

/* Get the record ROWID's from the RECORD-SOURCE.                             */

{adm/template/incl/row-get.i}

/* FIND each record specified by the RECORD-SOURCE.                           */

{adm/template/incl/row-find.i "S_Adresse"}
{adm/template/incl/row-find.i "S_Kunde"}

/* Process the newly available records (i.e. display fields, open queries,    */
/* and/or pass records on to any RECORD-TARGETS).                             */

{adm/template/incl/row-end.i}

end procedure. /* adm-row-available */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE local-display-fields V-table-Win 
PROCEDURE local-display-fields :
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

define variable dAE_J  as decimal no-undo.
define variable dAE_VJ as decimal no-undo.

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Code placed here will execute PRIOR to standard behavior. */

if gtDateOfFYSAct <> ? then
do:

  assign
    gcWEBez_1           = {fn pa_cCurShortDescOfDomCur}
    gcWEBez_2           = gcWEBez_1
    gcTage              = 'Tage':T20
    giAussenstandsdauer = 0
    gdAuftragswert_J    = 0
    gdAuftragswert_VJ   = 0
    gdRohertrag_J       = 0
    gdRohertrag_VJ      = 0
    giAnzAngebot_J      = 0
    giAnzAngebot_VJ     = 0
    giAnzAuftrag_J      = 0
    giAnzAuftrag_VJ     = 0
    giAnzGut_J          = 0
    giAnzGut_VJ         = 0
    giAnzLS_J           = 0
    giAnzLS_VJ          = 0
    giAnzMahn_J         = 0
    giAnzMahn_VJ        = 0
    giAnzRE_J           = 0
    giAnzRE_VJ          = 0
    dAE_J               = 0
    dAE_VJ              = 0
    .

  if available S_Kunde then do:

    &IF LOOKUP("F_":U,"{&PA-MODULE}":U) > 0 &THEN

      assign
        giAussenstandsdauer = iAussenstandsdauer(pa-Firma,
                                                 S_Kunde.Kunde,
                                                 today - 365,
                                                 today)

        giAnzMahn_J  = iAnzahlMahnung(pa-Firma,
                                      S_Kunde.Kunde,
                                      gtDateOfFYSAct,
                                      today)

        giAnzMahn_VJ = iAnzahlMahnung(pa-Firma,
                                      S_Kunde.Kunde,
                                      gtDateOfFYSPre,
                                      gtDateOfFYSAct - 1)
        .
    &ENDIF

    &IF LOOKUP("IA":U,"{&PA-MODULE}":U) > 0 &THEN

      /* Actual Year */

      for each IA_Statistik
        where IA_Statistik.Firma                = pa-Firma
          and IA_Statistik.SBM_ProfitCenter_ID  = '':U
          and IA_Statistik.AuswArt              = '001':U
          and IA_Statistik.Periodentyp          = 2
          and IA_Statistik.Jahr                 = giCalYearToAct
          and IA_Statistik.Periode             <= giMonthToAct
          and IA_Statistik.Periode             >= (if giCalYearFromAct = giCalYearToAct then
                                                     giMonthFromAct
                                                   else
                                                     1)
          and IA_Statistik.Schluessel_1         = {stamm/incl/s_kunde.sl
                                                    &Tabelle = "S_Kunde"}
          and IA_Statistik.Schluessel_2         = '':U
        no-lock:

        assign
          gdRohertrag_J  = gdRohertrag_J
                           + round(IA_Statistik.REKO,0)
                           + round(IA_Statistik.RELA,0)
                           + round(IA_Statistik.REST,0)
          giAnzAngebot_J = giAnzAngebot_J + IA_Statistik.AnzAng
          giAnzAuftrag_J = giAnzAuftrag_J + IA_Statistik.AnzAuf
          giAnzGut_J     = giAnzGut_J     + IA_Statistik.AnzGU
          giAnzLS_J      = giAnzLS_J      + IA_Statistik.AnzLS
          giAnzRE_J      = giAnzRE_J      + IA_Statistik.AnzRE
          dAE_J          = dAE_J
                           + round(IA_Statistik.AEKO,0)
                           + round(IA_Statistik.AELA,0)
                           + round(IA_Statistik.AEST,0)
                           + round(IA_Statistik.AEZU,0)
                           + round(IA_Statistik.AEFR,0)
          .
      end. /* for each IA_Statistik */

      if giCalYearFromAct < giCalYearToAct then

        for each IA_Statistik
          where IA_Statistik.Firma                = pa-Firma
            and IA_Statistik.SBM_ProfitCenter_ID  = '':U
            and IA_Statistik.AuswArt              = '001':U
            and IA_Statistik.Periodentyp          = 2
              and IA_Statistik.Jahr               = giCalYearFromAct
              and IA_Statistik.Periode           >= giMonthFromAct
            and IA_Statistik.Schluessel_1         = {stamm/incl/s_kunde.sl
                                                      &Tabelle = "S_Kunde"}
            and IA_Statistik.Schluessel_2         = '':U
          no-lock:

          assign
            gdRohertrag_J  = gdRohertrag_J
                             + round(IA_Statistik.REKO,0)
                             + round(IA_Statistik.RELA,0)
                             + round(IA_Statistik.REST,0)
            giAnzAngebot_J = giAnzAngebot_J + IA_Statistik.AnzAng
            giAnzAuftrag_J = giAnzAuftrag_J + IA_Statistik.AnzAuf
            giAnzGut_J     = giAnzGut_J     + IA_Statistik.AnzGU
            giAnzLS_J      = giAnzLS_J      + IA_Statistik.AnzLS
            giAnzRE_J      = giAnzRE_J      + IA_Statistik.AnzRE
            dAE_J          = dAE_J
                             + round(IA_Statistik.AEKO,0)
                             + round(IA_Statistik.AELA,0)
                             + round(IA_Statistik.AEST,0)
                             + round(IA_Statistik.AEZU,0)
                             + round(IA_Statistik.AEFR,0)
            .
        end. /* for each IA_Statistik */

      /* Previous Year */

      for each IA_Statistik
        where IA_Statistik.Firma                = pa-Firma
          and IA_Statistik.SBM_ProfitCenter_ID  = '':U
          and IA_Statistik.AuswArt              = '001':U
          and IA_Statistik.Periodentyp          = 2
          and IA_Statistik.Jahr                 = giCalYearToPre
          and IA_Statistik.Periode             <= giMonthToPre
          and IA_Statistik.Periode             >= (if giCalYearFromPre = giCalYearToPre then
                                                     giMonthFromPre
                                                   else
                                                     1)
          and IA_Statistik.Schluessel_1         = {stamm/incl/s_kunde.sl
                                                     &Tabelle = "S_Kunde"}
          and IA_Statistik.Schluessel_2         = '':U
        no-lock:

        assign
          gdRohertrag_VJ  = gdRohertrag_VJ
                            + round(IA_Statistik.REKO,0)
                            + round(IA_Statistik.RELA,0)
                            + round(IA_Statistik.REST,0)
          giAnzAngebot_VJ = giAnzAngebot_VJ + IA_Statistik.AnzAng
          giAnzAuftrag_VJ = giAnzAuftrag_VJ + IA_Statistik.AnzAuf
          giAnzGut_VJ     = giAnzGut_VJ     + IA_Statistik.AnzGU
          giAnzLS_VJ      = giAnzLS_VJ      + IA_Statistik.AnzLS
          giAnzRE_VJ      = giAnzRE_VJ      + IA_Statistik.AnzRE
          dAE_VJ          = dAE_VJ
                            + round(IA_Statistik.AEKO,0)
                            + round(IA_Statistik.AELA,0)
                            + round(IA_Statistik.AEST,0)
                            + round(IA_Statistik.AEZU,0)
                            + round(IA_Statistik.AEFR,0)
          .
      end. /* for each IA_Statistik */

      if giCalYearFromPre < giCalYearToPre then

        for each IA_Statistik
          where IA_Statistik.Firma                = pa-Firma
            and IA_Statistik.SBM_ProfitCenter_ID  = '':U
            and IA_Statistik.AuswArt              = '001':U
            and IA_Statistik.Periodentyp          = 2
            and IA_Statistik.Jahr                 = giCalYearFromPre
            and IA_Statistik.Periode             >= giMonthFromPre
            and IA_Statistik.Schluessel_1         = {stamm/incl/s_kunde.sl
                                                      &Tabelle = "S_Kunde"}
            and IA_Statistik.Schluessel_2         = '':U
          no-lock:

          assign
            gdRohertrag_VJ  = gdRohertrag_VJ
                              + round(IA_Statistik.REKO,0)
                              + round(IA_Statistik.RELA,0)
                              + round(IA_Statistik.REST,0)
            giAnzAngebot_VJ = giAnzAngebot_VJ + IA_Statistik.AnzAng
            giAnzAuftrag_VJ = giAnzAuftrag_VJ + IA_Statistik.AnzAuf
            giAnzGut_VJ     = giAnzGut_VJ     + IA_Statistik.AnzGU
            giAnzLS_VJ      = giAnzLS_VJ      + IA_Statistik.AnzLS
            giAnzRE_VJ      = giAnzRE_VJ      + IA_Statistik.AnzRE
            dAE_VJ          = dAE_VJ
                              + round(IA_Statistik.AEKO,0)
                              + round(IA_Statistik.AELA,0)
                              + round(IA_Statistik.AEST,0)
                              + round(IA_Statistik.AEZU,0)
                              + round(IA_Statistik.AEFR,0)
            .
        end. /* for each IA_Statistik */


      assign
        gdAuftragswert_J  = (if giAnzAuftrag_J <> 0 then
                               round(dAE_J / giAnzAuftrag_J,0)
                             else
                               0)
        gdAuftragswert_VJ = (if giAnzAuftrag_VJ <> 0 then
                               round(dAE_VJ / giAnzAuftrag_VJ,0)
                             else
                               0)
        .

    &ENDIF

  end. /* if available S_Kunde  */
end. /* if gtDateOfFYSAct <> ? */

/* Dispatch standard ADM method.                             */
run dispatch in this-procedure ( 'display-fields':U ) .

/* Code placed here will execute AFTER standard behavior.    */

end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE local-initialize V-table-Win 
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

define variable tdate as date no-undo init today. /* change init value to test */

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Code placed here will execute PRIOR to standard behavior. */

/* Dispatch standard ADM method.                             */
run dispatch in this-procedure ( 'initialize':U ) .

/* Code placed here will execute AFTER standard behavior.    */

if return-value <> 'adm-error':U then do:

  &IF "{&PA_IA_GJSTATISTIK}" = "1":U &THEN

  /* pa_IA_GJStatistik: Statistiken geschäftsjahresbezogen zeigen (b__alp00.cdf) */
  /* Relevant ist immer die letzte Einstellung des Geschäftsjahres, d.h. es      */
  /* werden bei der Visualisierung für die Vergangenheit keine Wechsel berück-   */
  /* sichtigt, da sonst kein sinnvoller Vorperiodenvergleich möglich ist         */

  /* --> daher keine Ermittlung von gtDateOfFYSPre über pa_tFiYearDateOfFYS ..   */
  /* .. der Vorjahreszeitraum ist also immer ein komplettes Jahr                 */

    assign
      gtDateOfFYSAct  = {fnarg pa_tFiYearDateOfFYS "pa-Firma, tdate"}
/*    gtDateOfFYSPre  = {fnarg pa_tFiYearDateOfFYS "pa-Firma, gtDateOfFYSAct - 1"} */
      gtDateOfFYSPre  = date ( month (gtDateOfFYSAct), day (gtDateOfFYSAct), year (gtDateOfFYSAct) - 1)
      .
  &ELSE

    assign
      gtDateOfFYSAct  = date (01, 01, year (tdate))
      gtDateOfFYSPre  = date (01, 01, year (tdate) - 1)
      .
  &ENDIF

  assign
    giMonthToAct      = month (tdate)
    giCalYearToAct    = year (tdate)

    giMonthFromAct    = month (gtDateOfFYSAct)
    giCalYearFromAct  = year (gtDateOfFYSAct)

    giMonthToPre      = month (gtDateOfFYSAct - 1)
    giCalYearToPre    = year (gtDateOfFYSAct - 1)

    giMonthFromPre    = month (gtDateOfFYSPre)
    giCalYearFromPre  = year (gtDateOfFYSPre)
    .


  &IF LOOKUP("F_":U,"{&PA-MODULE}":U) = 0 &THEN

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzMahn_J:handle in frame {&FRAME-NAME},
      yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzMahn_VJ:handle in frame {&FRAME-NAME},
      yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAussenstandsdauer:handle in frame {&FRAME-NAME},
      yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gcTage:handle in frame {&FRAME-NAME},
      yes"}.

  &ENDIF

  &IF LOOKUP("IA":U,"{&PA-MODULE}":U) = 0 &THEN

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gcWEBez_1:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gcWEBez_2:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdAuftragswert_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdAuftragswert_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdRohertrag_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdRohertrag_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzAngebot_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzAngebot_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzAuftrag_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzAuftrag_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzGut_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzGut_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzLS_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzLS_VJ:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzRE_J:handle in frame {&FRAME-NAME},
       yes"}.

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "giAnzRE_VJ:handle in frame {&FRAME-NAME},
       yes"}.

  &ENDIF

  {fnarg
    pa_lUISvcAttachWidget
    "giAussenstandsdauer:handle in frame {&frame-name},
     gcTage:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdRohertrag_J:handle in frame {&frame-name},
     gdRohertrag_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdRohertrag_VJ:handle in frame {&frame-name},
     gcWEBez_1:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdAuftragswert_J:handle in frame {&frame-name},
     gdAuftragswert_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdAuftragswert_VJ:handle in frame {&frame-name},
     gcWEBez_2:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzAngebot_J:handle in frame {&frame-name},
     giAnzAngebot_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzAuftrag_J:handle in frame {&frame-name},
     giAnzAuftrag_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzLS_J:handle in frame {&frame-name},
     giAnzLS_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzRE_J:handle in frame {&frame-name},
     giAnzRE_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzGut_J:handle in frame {&frame-name},
     giAnzGut_VJ:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "giAnzMahn_J:handle in frame {&frame-name},
     giAnzMahn_VJ:handle in frame {&frame-name}"}.

  run dispatch ('display-fields':u).

end. /* if return-value <> 'adm-error':U */

end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE send-key V-table-Win  adm/support/proc/_key-snd.p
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

{adm/template/incl/sndkycas.i "Kunde" "S_Kunde" "Kunde" " "}
{adm/template/incl/sndkycas.i "S_Adresse_Obj" "S_Adresse" "S_Adresse_Obj" " "}
{adm/template/incl/sndkycas.i "S_Kunde_Obj" "S_Kunde" "S_Kunde_Obj" " "}
{adm/template/incl/sndkycas.i "Dunning_S_Adresse_Obj" "S_Kunde" "Dunning_S_Adresse_Obj" " "}

/* Close the CASE statement and end the procedure.                            */

{adm/template/incl/sndkyend.i}

end procedure. /* send-key */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE send-records V-table-Win  adm/support/proc/ds_rec01.p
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

{adm/template/incl/snd-list.i "S_Adresse"}
{adm/template/incl/snd-list.i "S_Kunde"}

/* Deal with any unexpected table requests before closing.                    */

{adm/template/incl/snd-end.i}

end procedure. /* send-records */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE state-changed V-table-Win 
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

  /* Object instance CASEs can go here to replace standard behavior           */
  /* or add new cases.                                                        */

  {adm/template/incl/dt_viw00.if}

end case.

end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

