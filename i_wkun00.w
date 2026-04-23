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
/*  Name.......: i_wkun00.w                                                  */
/*  Bereich....: INFO/KERN                                                   */
/*                                                                           */
/*  erstellt am: 04.02.1999                                                  */
/*  Autor......: Wilfried Latsch                                             */
/*                                                                           */
/*  Version....: @PAVERSION@ vom @PADATE@/@PALASTAUTHOR@                     */
/*                                                                           */
/*---------------------------------------------------------------------------*/
/*  AUFGABE                                                                  */
/*---------------------------------------------------------------------------*/
/*                                                                           */
/*  Viewer zu Kundeninfo                                                     */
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

create widget-pool.

/*---------------------------------------------------------------------------*/
/* Definitionen                                                              */
/*---------------------------------------------------------------------------*/

/* KONSTANTEN ---------------------------------------------------------------*/
/* Systemkonstanten **********************************************************/

&GLOBAL-DEFINE pa-Autor             Wilfried Latsch
&GLOBAL-DEFINE pa-Version           @PAVERSION@
&GLOBAL-DEFINE pa-Datum             @PADATE@
&GLOBAL-DEFINE pa-Letzter           @PALASTAUTHOR@

&GLOBAL-DEFINE pa-GenVersion       UIB
&GLOBAL-DEFINE pa-ProgrammTyp      SmartViewer
&GLOBAL-DEFINE pa-Template         adm/template/proc/dt_viw00.w
&GLOBAL-DEFINE pa-TemplateVersion  1.08
&GLOBAL-DEFINE pa-XBasisName       i_wkun00_w

/* lokale Konstanten *********************************************************/


/* EXTERNE DEFINITIONEN -----------------------------------------------------*/

{adm/template/incl/dt_viw00.df}


/* LOKALE OBJEKTE -----------------------------------------------------------*/
/* Variable ******************************************************************/
/*   Name               Funktion                                             */
/*   ------------------ ---------------------------------------------------- */
/*****************************************************************************/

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
&Scoped-define EXTERNAL-TABLES S_Kunde
&Scoped-define FIRST-EXTERNAL-TABLE S_Kunde


/* Need to scope the external tables to this procedure                  */
DEFINE QUERY external_tables FOR S_Kunde.
/* Standard List Definitions                                            */
&Scoped-Define DISPLAYED-OBJECTS gtLetztesAngebot gtLetztesAngebot_Info ~
gdUmsatzMonat gcValueDesc1 gtLetzterAuftrag gtLetzterAuftrag_Info ~
gdUmsatzJahr gcValueDesc2 gtLetzterLieferschein gtLetzterLieferschein_Info ~
gdUmsatzVorJahr gcValueDesc3 gtLetzteRechnung gtLetzteRechnung_Info ~
gdKreditlimit gcValueDesc4 gtLetzteZahlung gtLetzteZahlung_Info gdSaldo ~
gcValueDesc5 gtLetzteMahnung gtLetzteMahnung_Info gdIRIBA gcIValueDesc ~
gdGesamtobligo gcValueDesc6 gdGesamtobligo2 gcValueDesc7 

/* Custom List Definitions                                              */
/* PA-CREATE-FIELDS,ADM-ASSIGN-FIELDS,List-3,List-4,PA-PROMPT-FIELDS,PA-SEARCH-FIELDS */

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
<Constants>
***/
/***
</Constants>
<InfoFields>
gtLetzteMahnung|day|||gtLetzteMahnung_Info
gtLetzteZahlung|day|||gtLetzteZahlung_Info
gtLetzteRechnung|day|||gtLetzteRechnung_Info
gtLetzterLieferschein|day|||gtLetzterLieferschein_Info
gtLetzterAuftrag|day|||gtLetzterAuftrag_Info
gtLetztesAngebot|day|||gtLetztesAngebot_Info
</InfoFields> */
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
S_Kunde_Obj||y|basis.S_Kunde.S_Kunde_Obj||||||
Dunning_S_Adresse_Obj||y|basis.S_Kunde.Dunning_S_Adresse_Obj||||||
SBM_Cession_Obj||y|basis.S_Kunde.SBM_Cession_Obj||||||
SBM_DunningParameter_Obj||y|basis.S_Kunde.SBM_DunningParameter_Obj||||||
I_S_BankVerb_Obj||y|basis.S_Kunde.I_S_BankVerb_Obj||||||
S_BankVerb_Obj||y|basis.S_Kunde.S_BankVerb_Obj||||||
</FOREIGN-KEYS>
<EXECUTING-CODE>
**************************
* Set attributes related to FOREIGN KEYS
*/
run set-attribute-list (
    'Keys-Accepted = "",
     Keys-Supplied = ",S_Kunde_Obj,Dunning_S_Adresse_Obj,SBM_Cession_Obj,SBM_DunningParameter_Obj,I_S_BankVerb_Obj,S_BankVerb_Obj"':U).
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
</TITLE-CODE EDITABLE>
<CONSTANTS></CONSTANTS>  */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _XFTR "Skin Client Support" V-table-Win _INLINE
/* Actions: ? ? ? ? adm/support/proc/ds_skc00.p */
/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Prototypes ********************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD dFindeLetzteMahnung V-table-Win 
FUNCTION dFindeLetzteMahnung returns date
  (piKunde as integer) FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD dFindeLetztesBelegdatum V-table-Win 
FUNCTION dFindeLetztesBelegdatum returns date
  (piKunde    as integer, 
   pcBelegArt as character) FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION-FORWARD dFindeLetzteZahlung V-table-Win 
FUNCTION dFindeLetzteZahlung returns date
  (piKunde as integer) FORWARD.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


/* ***********************  Control Definitions  ********************** */


/* Definitions of the field level widgets                               */
DEFINE VARIABLE gcIValueDesc AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc1 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc2 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc3 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc4 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc5 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc6 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gcValueDesc7 AS CHARACTER FORMAT "X(4)":U 
     VIEW-AS FILL-IN 
     SIZE 8 BY 1 NO-UNDO.

DEFINE VARIABLE gdGesamtobligo AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Gesamtobligo":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdGesamtobligo2 AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Gesamtobligo o Auf":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 TOOLTIP "Gesamtobligo ohne Aufträge":T40 NO-UNDO.

DEFINE VARIABLE gdIRIBA AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "RIBA":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 TOOLTIP "bei Bank eingereicht/Risiko":T65 NO-UNDO.

DEFINE VARIABLE gdKreditlimit AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Kreditlimit":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdSaldo AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "OP-Saldo":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdUmsatzJahr AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Umsatz Jahr":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdUmsatzMonat AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Umsatz Monat":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gdUmsatzVorJahr AS DECIMAL FORMAT "zzz,zzz,zz9.99-":U INITIAL 0 
     LABEL "Umsatz Vorjahr":R18 
     VIEW-AS FILL-IN 
     SIZE 20 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteMahnung AS DATE FORMAT "99.99.9999":U 
     LABEL "letzte Mahnung":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteMahnung_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzterAuftrag AS DATE FORMAT "99.99.9999":U 
     LABEL "letzter Auftrag":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzterAuftrag_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteRechnung AS DATE FORMAT "99.99.9999":U 
     LABEL "letzte Rechnung":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteRechnung_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzterLieferschein AS DATE FORMAT "99.99.9999":U 
     LABEL "letzter Liefersch":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzterLieferschein_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetztesAngebot AS DATE FORMAT "99.99.9999":U 
     LABEL "letztes Angebot":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetztesAngebot_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteZahlung AS DATE FORMAT "99.99.9999":U 
     LABEL "letzte Zahlung":R18 
     VIEW-AS FILL-IN 
     SIZE 12 BY 1 NO-UNDO.

DEFINE VARIABLE gtLetzteZahlung_Info AS CHARACTER FORMAT "x(256)":U 
     VIEW-AS FILL-IN 
     SIZE 4 BY 1 NO-UNDO.


/* ************************  Frame Definitions  *********************** */

DEFINE FRAME F-Main
     gtLetztesAngebot AT ROW 1 COL 21 COLON-ALIGNED
     gtLetztesAngebot_Info AT ROW 1 COL 33 COLON-ALIGNED NO-LABEL
     gdUmsatzMonat AT ROW 1 COL 81 COLON-ALIGNED
     gcValueDesc1 AT ROW 1 COL 101 COLON-ALIGNED NO-LABEL
     gtLetzterAuftrag AT ROW 2 COL 21 COLON-ALIGNED
     gtLetzterAuftrag_Info AT ROW 2 COL 33 COLON-ALIGNED NO-LABEL
     gdUmsatzJahr AT ROW 2 COL 81 COLON-ALIGNED
     gcValueDesc2 AT ROW 2 COL 101 COLON-ALIGNED NO-LABEL
     gtLetzterLieferschein AT ROW 3 COL 21 COLON-ALIGNED
     gtLetzterLieferschein_Info AT ROW 3 COL 33 COLON-ALIGNED NO-LABEL
     gdUmsatzVorJahr AT ROW 3 COL 81 COLON-ALIGNED
     gcValueDesc3 AT ROW 3 COL 101 COLON-ALIGNED NO-LABEL
     gtLetzteRechnung AT ROW 4 COL 21 COLON-ALIGNED
     gtLetzteRechnung_Info AT ROW 4 COL 33 COLON-ALIGNED NO-LABEL
     gdKreditlimit AT ROW 4.5 COL 81 COLON-ALIGNED
     gcValueDesc4 AT ROW 4.5 COL 101 COLON-ALIGNED NO-LABEL
     gtLetzteZahlung AT ROW 5 COL 21 COLON-ALIGNED
     gtLetzteZahlung_Info AT ROW 5 COL 33 COLON-ALIGNED NO-LABEL
     gdSaldo AT ROW 5.5 COL 81 COLON-ALIGNED
     gcValueDesc5 AT ROW 5.5 COL 101 COLON-ALIGNED NO-LABEL
     gtLetzteMahnung AT ROW 6 COL 21 COLON-ALIGNED
     gtLetzteMahnung_Info AT ROW 6 COL 33 COLON-ALIGNED NO-LABEL
     gdIRIBA AT ROW 6.5 COL 81 COLON-ALIGNED
     gcIValueDesc AT ROW 6.5 COL 101 COLON-ALIGNED NO-LABEL
     gdGesamtobligo AT ROW 7.5 COL 81 COLON-ALIGNED
     gcValueDesc6 AT ROW 7.5 COL 101 COLON-ALIGNED NO-LABEL
     gdGesamtobligo2 AT ROW 8.5 COL 81 COLON-ALIGNED
     gcValueDesc7 AT ROW 8.5 COL 101 COLON-ALIGNED NO-LABEL
    WITH 1 DOWN NO-BOX KEEP-TAB-ORDER OVERLAY 
         SIDE-LABELS NO-UNDERLINE THREE-D 
         AT COL 1 ROW 1 SCROLLABLE .


/* *********************** Procedure Settings ************************ */

&ANALYZE-SUSPEND _PROCEDURE-SETTINGS
/* Settings for THIS-PROCEDURE
   Type: SmartViewer
   External Tables: basis.S_Kunde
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
         HEIGHT             = 8.96
         WIDTH              = 111.5.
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
   NOT-VISIBLE FRAME-NAME Size-to-Fit                                   */
ASSIGN 
       FRAME F-Main:SCROLLABLE       = FALSE
       FRAME F-Main:HIDDEN           = TRUE.

/* SETTINGS FOR FILL-IN gcIValueDesc IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc1 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc2 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc3 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc4 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc5 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc6 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gcValueDesc7 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdGesamtobligo IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdGesamtobligo2 IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdIRIBA IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdKreditlimit IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdSaldo IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdUmsatzJahr IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdUmsatzMonat IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gdUmsatzVorJahr IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteMahnung IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteMahnung_Info IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzterAuftrag IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzterAuftrag_Info IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteRechnung IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteRechnung_Info IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzterLieferschein IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzterLieferschein_Info IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetztesAngebot IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetztesAngebot_Info IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteZahlung IN FRAME F-Main
   NO-ENABLE                                                            */
/* SETTINGS FOR FILL-IN gtLetzteZahlung_Info IN FRAME F-Main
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





/* ************************  Control Triggers  ************************ */

&Scoped-define SELF-NAME gtLetzteMahnung
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetzteMahnung V-table-Win
ON leave OF gtLetzteMahnung IN FRAME F-Main /* letzte Mahnung */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteMahnung"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteMahnung"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME gtLetzterAuftrag
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetzterAuftrag V-table-Win
ON leave OF gtLetzterAuftrag IN FRAME F-Main /* letzter Auftrag */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetzterAuftrag"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetzterAuftrag"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME gtLetzteRechnung
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetzteRechnung V-table-Win
ON leave OF gtLetzteRechnung IN FRAME F-Main /* letzte Rechnung */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteRechnung"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteRechnung"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME gtLetzterLieferschein
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetzterLieferschein V-table-Win
ON leave OF gtLetzterLieferschein IN FRAME F-Main /* letzter Liefersch */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetzterLieferschein"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetzterLieferschein"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME gtLetztesAngebot
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetztesAngebot V-table-Win
ON leave OF gtLetztesAngebot IN FRAME F-Main /* letztes Angebot */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetztesAngebot"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetztesAngebot"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&Scoped-define SELF-NAME gtLetzteZahlung
&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CONTROL gtLetzteZahlung V-table-Win
ON leave OF gtLetzteZahlung IN FRAME F-Main /* letzte Zahlung */
do:
  {adm/template/incl/dt_uit00.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteZahlung"}

  {adm/template/incl/dt_viw03.if}

  {adm/template/incl/dt_uit01.if
     &UserExitName = "ON_LEAVE_OF_gtLetzteZahlung"}
end.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME


&UNDEFINE SELF-NAME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _CUSTOM _MAIN-BLOCK V-table-Win 


/* ***************************  Main Block  *************************** */

  &IF DEFINED(UIB_IS_RUNNING) <> 0 &THEN
    run dispatch in THIS-PROCEDURE ('initialize':U).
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

{adm/template/incl/row-list.i "S_Kunde"}

/* Get the record ROWID's from the RECORD-SOURCE.                             */

{adm/template/incl/row-get.i}

/* FIND each record specified by the RECORD-SOURCE.                           */

{adm/template/incl/row-find.i "S_Kunde"}

/* Process the newly available records (i.e. display fields, open queries,    */
/* and/or pass records on to any RECORD-TARGETS).                             */

{adm/template/incl/row-end.i}

end procedure. /* adm-row-available */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _PROCEDURE display-InfoFields V-table-Win  adm/support/proc/ds_inf02.p
PROCEDURE display-InfoFields :
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Display Infofields                                                         */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* pcFields    list of fields to display                                      */
/*                                                                            */
/*----------------------------------------------------------------------------*/

define input        parameter pcFields as character     no-undo.

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* User Exits */

{&{&PA-XBasisName}_C_Display-InfoFields}
{&{&PA-XBasisName}_U_Display-InfoFields}
{&{&PA-XBasisName}_Q_Display-InfoFields}
{&{&PA-XBasisName}_Display-InfoFields}
{&{&PA-XBasisName}_Y_Display-InfoFields}

return.

end procedure. /* display-InfoFields */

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
/*----------------------------------------------------------------------------*/

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/

define variable dAuftraege      as decimal decimals 2 no-undo.
define variable dRechnungen     as decimal decimals 2 no-undo.
define variable dLieferscheine  as decimal decimals 2 no-undo.
define variable dAnzahlungen    as decimal decimals 2 no-undo.
define variable dAbrufauftraege as decimal decimals 2 no-undo.

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Code placed here will execute PRIOR to standard behavior. */

if available S_Kunde then do:

  assign
    gtLetzterAuftrag      = dFindeLetztesBelegdatum(S_Kunde.Kunde, 'U':U)
    gtLetzterLieferschein = dFindeLetztesBelegdatum(S_Kunde.Kunde, 'L':U)
    gtLetzteRechnung      = dFindeLetztesBelegdatum(S_Kunde.Kunde, 'R':U)
    gtLetztesAngebot      = dFindeLetztesBelegdatum(S_Kunde.Kunde, 'A':U)
    &IF LOOKUP("FO":U,"{&PA-MODULE}":U) > 0 &THEN
    gtLetzteZahlung       = dFindeLetzteZahlung(S_Kunde.Kunde)
    gtLetzteMahnung       = dFindeLetzteMahnung(S_Kunde.Kunde)
    &ELSE
    gtLetzteZahlung = ?
    gtLetzteMahnung = ?
    &ENDIF
    gdKreditlimit         = S_Kunde.Kreditlimit
    .


  do on error undo, return 'ADM-ERROR':U:
    info.aus.cls.IACStatisticsSvc:prpoInstance:MonthYearPrevYearInfo('001':U,
                                                                     {stamm/incl/s_kunde.sl
                                                                       &Tabelle = "S_Kunde"},
                                                                     '':U,
                                                                     year(today),
                                                                     month(today),
                                                                     'VKGES':U,
                                                                     output gdUmsatzMonat,
                                                                     output gdUmsatzJahr,
                                                                     output gdUmsatzVorJahr).
  end.

  &IF lookup ("V_":U,"{&PA-MODULE}":U) > 0 &THEN

    {adm/incl/d__run03.if
      &Procedure   = "vert/base/proc/vbndoc02.p"
      &Arguments   = "S_Kunde.Kunde,
                      output dAuftraege,
                      output gdGesamtobligo,
                      output gdKreditlimit,
                      output dLieferscheine,
                      output gdSaldo,
                      output dRechnungen,
                      output dAnzahlungen,
                      output dAbrufauftraege"
      &ErrorFunct  = "return 'ADM-ERROR':U."
    }

    gdGesamtobligo2 = gdGesamtobligo - dAuftraege.

  &ELSE

    gdSaldo = gateway.cls.GSCBalanceSvc:prpoInstance:dTotalBalance
                (pa-Firma,
                 S_Kunde.Kunde,
                 yes /* Run on Appserver? */).

  &ENDIF

end.  /* if available S_Kunde */

else
  assign
    gtLetzterAuftrag      = ?
    gtLetzterLieferschein = ?
    gtLetzteRechnung      = ?
    gtLetzteZahlung       = ?
    gtLetzteMahnung       = ?
    gdSaldo               = 0
    gdKreditLimit         = 0
    gdUmsatzMonat         = 0
    gdUmsatzJahr          = 0
    gdUmsatzVorJahr       = 0
    gdGesamtobligo        = 0
    gdGesamtobligo2       = 0
    .

if available S_Kunde then do:

  if    gdGesamtobligo                  > gdKreditlimit
    and S_Kunde.Kreditlimit_ueberwachen = yes then

    {fnarg
      pa_lUISvcSetWidgetColor
      "gdGesamtobligo:handle in frame {&FRAME-NAME},
       'DM_WarningBGColor,DM_WarningFGColor':U"
    }.

  else

    {fnarg
      pa_lUISvcSetWidgetColor
      "gdGesamtobligo:handle in frame {&FRAME-NAME},
      'DM_DataDisplayBGColor,DM_DataDisplayFGColor':U"
    }.

  if    gdGesamtobligo2                 > gdKreditlimit
    and S_Kunde.Kreditlimit_ueberwachen = yes then

    {fnarg
      pa_lUISvcSetWidgetColor
      "gdGesamtobligo2:handle in frame {&FRAME-NAME},
       'DM_WarningBGColor,DM_WarningFGColor':U"
    }.

  else

    {fnarg
      pa_lUISvcSetWidgetColor
      "gdGesamtobligo2:handle in frame {&FRAME-NAME},
      'DM_DataDisplayBGColor,DM_DataDisplayFGColor':U"
    }.

end. /* if available S_Kunde then */

else do:

  {fnarg
    pa_lUISvcSetWidgetColor
    "gdGesamtobligo:handle in frame {&FRAME-NAME},
    'DM_DataDisplayBGColor,DM_DataDisplayFGColor':U"
  }.

  {fnarg
    pa_lUISvcSetWidgetColor
    "gdGesamtobligo2:handle in frame {&FRAME-NAME},
    'DM_DataDisplayBGColor,DM_DataDisplayFGColor':U"
  }.

end.

if pACConnectionSvc:prpcLocalization = 'I':U then
do:

  gdIRIBA = 0.

  /* summarize open RIBAs                      */
  /* State 2 =  handed to bank, State 3 = risk */

  if available S_Kunde then

    Summation:
    for each FO_I_RIBA
      fields (Amount)
      where FO_I_RIBA.Firma   = {firma/fbbuchu.fir pa-Firma}
        and FO_I_RIBA.Account = S_Kunde.Kunde
      no-lock,
      last FO_I_RIBAStatusHistory
      fields ()
      where FO_I_RIBAStatusHistory.Firma         = {firma/fbbuchu.fir pa-Firma}
        and FO_I_RIBAStatusHistory.Aktiv         = yes
        and FO_I_RIBAStatusHistory.RIBANumber    = FO_I_RIBA.RIBANumber
        and (FO_I_RIBAStatusHistory.RIBAState    = 2
             or FO_I_RIBAStatusHistory.RIBAState = 3)
      use-index aktiv
      no-lock
      on error  undo Summation, leave Summation
      on endkey undo Summation, leave Summation:

      gdIRIBA = gdIRIBA + FO_I_RIBA.Amount.

    end. /* for each FO_I_RIBA */

  /* add RIBA amount to total liabilities */

  assign
    gdGesamtobligo  = gdGesamtobligo  + gdIRIBA
    gdGesamtobligo2 = gdGesamtobligo2 + gdIRIBA
    .

end. /* if pACConnectionSvc:prpcLocalization = 'I':U then */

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
/*----------------------------------------------------------------------------*/

/* Variables -----------------------------------------------------------------*/
/*----------------------------------------------------------------------------*/

define variable iWaehrungNK   as integer   no-undo init ?.

/* Buffers -------------------------------------------------------------------*/

/*----------------------------------------------------------------------------*/
/* Processing                                                                 */
/*----------------------------------------------------------------------------*/

/* Code placed here will execute PRIOR to standard behavior. */


assign
  iWaehrungNK
    = {fn pa_iCurDecimalsOfDomCur}
  {setwidgetattr
     "gdSaldo"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
     "in frame {&frame-name}"}
  {setwidgetattr
     "gdUmsatzMonat"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
     "in frame {&frame-name}"}
  {setwidgetattr
     "gdUmsatzJahr"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
     "in frame {&frame-name}"}
  {setwidgetattr
     "gdUmsatzVorJahr"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
     "in frame {&frame-name}"}
  {setwidgetattr
     "gdKreditlimit"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
     "in frame {&frame-name}"}
  {setwidgetattr
     "gdGesamtobligo"
     "format"
     "entry(iWaehrungNK + 1,{&pa_WertSummenFormat},{&pa-Delimiter4})"
     "in frame {&frame-name}"}
  gcValueDesc1 = {fn pa_cCurShortDescOfDomCur}
  gcValueDesc2 = gcValueDesc1
  gcValueDesc3 = gcValueDesc1
  gcValueDesc4 = gcValueDesc1
  gcValueDesc5 = gcValueDesc1
  gcValueDesc6 = gcValueDesc1
  gcValueDesc7 = gcValueDesc1
  .

if pACConnectionSvc:prpcLocalization = 'I':U then
do:

  define variable iITemp   as integer   no-undo init ?.

  assign
    iITemp                                = {fn pa_iCurDecimalsOfDomCur}
    gcIValueDesc                          = {fn pa_cCurShortDescOfDomCur}
    {setwidgetattr
       "gdIRIBA"
       "format"
       "entry(iITemp + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
       "in frame {&frame-name}"}
    .

end. /* if pACConnectionSvc:prpcLocalization = 'I':U then */

/* Dispatch standard ADM method.                             */
run dispatch in this-procedure ( 'initialize':U ) .

/* Code placed here will execute AFTER standard behavior.    */

/* setze Währungsbezeichnung auf Eigenwährung */

if return-value <> 'adm-error':U then do:

  {fnarg
    pa_lUISvcAttachWidget
    "gdUmsatzMonat:handle in frame {&frame-name},
     gcValueDesc1:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdUmsatzJahr:handle in frame {&frame-name},
     gcValueDesc2:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdUmsatzVorJahr:handle in frame {&frame-name},
     gcValueDesc3:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdKreditlimit:handle in frame {&frame-name},
     gcValueDesc4:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdSaldo:handle in frame {&frame-name},
     gcValueDesc5:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdGesamtobligo:handle in frame {&frame-name},
     gcValueDesc6:handle in frame {&frame-name}"}.

  {fnarg
    pa_lUISvcAttachWidget
    "gdGesamtobligo2:handle in frame {&frame-name},
     gcValueDesc7:handle in frame {&frame-name}"}.

  &IF "{&pa_S_KreditlimitOhneAuftraege}" = "1" &THEN

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdGesamtobligo2:handle in frame {&FRAME-NAME},
       no"}.

    {setwidgetattr
       "gdGesamtobligo2"
       "format"
       "entry(iWaehrungNK + 1,{&pa_WERTSUMMENFORMAT},{&PA-DELIMITER4})"
       "in frame {&FRAME-NAME}"}.

  &ELSE

    {fnarg
      pa_lUISvcSetWidgetHiddenState
      "gdGesamtobligo2:handle in frame {&FRAME-NAME},
       yes"}.

  &ENDIF

  if not pACConnectionSvc:prpcLocalization = 'I':U then
    do:

      {fnarg
        pa_lUISvcSetWidgetHiddenState
        "gdIRIBA:handle in frame {&frame-name},
        yes"}.

      {fnarg
        pa_lUISvcSetWidgetHiddenState
        "gcIValueDesc:handle in frame {&frame-name},
        yes"}.

  end. /* if pACConnectionSvc:prpcLocalization = 'I':U then */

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

{adm/template/incl/sndkycas.i "S_Kunde_Obj" "S_Kunde" "S_Kunde_Obj" " "}
{adm/template/incl/sndkycas.i "Dunning_S_Adresse_Obj" "S_Kunde" "Dunning_S_Adresse_Obj" " "}
{adm/template/incl/sndkycas.i "SBM_Cession_Obj" "S_Kunde" "SBM_Cession_Obj" " "}
{adm/template/incl/sndkycas.i "SBM_DunningParameter_Obj" "S_Kunde" "SBM_DunningParameter_Obj" " "}
{adm/template/incl/sndkycas.i "I_S_BankVerb_Obj" "S_Kunde" "I_S_BankVerb_Obj" " "}
{adm/template/incl/sndkycas.i "S_BankVerb_Obj" "S_Kunde" "S_BankVerb_Obj" " "}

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

  when 'refresh':U then
    run dispatch ('display-fields':U).

end case.

end procedure.

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

/* ************************  Function Implementations ***************** */

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION dFindeLetzteMahnung V-table-Win 
FUNCTION dFindeLetzteMahnung returns date
  (piKunde as integer):
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Sucht die letzte Mahnung des übergebenen Kunden und liefert das            */
/* zugehörige Belegdatum zurück.                                              */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* piKunde  Kunde                                                             */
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

&IF LOOKUP("FO":U,"{&PA-MODULE}":U) > 0 &THEN
  find last FO_MahnKopf
    where FO_MahnKopf.Firma    = {firma/fbbuchu.fir pACConnectionSvc:prpcCompany}
      and FO_MahnKopf.Konto    = piKunde
      and FO_MahnKopf.gedruckt = yes
      and FO_MahnKopf.Storno   = no
    use-index Konto
    no-lock no-error.

  return (if available FO_MahnKopf then
            FO_MahnKopf.MahnDatum
          else
            ?).
&ELSE
  return ?.
&ENDIF

end function. /* dFindeLetzteMahnung */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION dFindeLetztesBelegdatum V-table-Win 
FUNCTION dFindeLetztesBelegdatum returns date
  (piKunde    as integer, 
   pcBelegArt as character):
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Sucht zur übergebenen Belegart den letztes Satz des übergebenen            */
/* Kunden und liefert das zugehörige Belegdatum zurück.                       */                                                                          
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* piKunde       Kunde                                                        */
/* pcBelegArt    BelegArt                                                     */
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

&IF lookup("V_":U,"{&PA-MODULE}":U) > 0  &THEN

  find last V_BelegKopf
    where V_BelegKopf.Firma    = {firma/vbelegko.fir pACConnectionSvc:prpcCompany}
      and V_BelegKopf.Kunde    = piKunde
      and V_BelegKopf.BelegArt = pcBelegArt
    use-index Lieferung
    no-lock no-error.

  if available V_BelegKopf then
    return V_BelegKopf.BelegDatum.
  else
    return ?.
&ELSE
  return ?.
&ENDIF

end function. /* dFindeLetztesBelegdatum */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

&ANALYZE-SUSPEND _UIB-CODE-BLOCK _FUNCTION dFindeLetzteZahlung V-table-Win 
FUNCTION dFindeLetzteZahlung returns date
  (piKunde as integer):
/* Description ---------------------------------------------------------------*/
/*                                                                            */
/* Sucht die letzte Zahlung des übergebenen Kunden und liefert das            */
/* zugehörige Belegdatum zurück.                                              */
/*                                                                            */
/* Notes ---------------------------------------------------------------------*/
/*                                                                            */
/*                                                                            */
/*                                                                            */
/* Parameters ----------------------------------------------------------------*/
/*                                                                            */
/* piKunde Kunde                                                              */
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

&IF LOOKUP("FO":U,"{&PA-MODULE}":U) > 0 &THEN

  /* Not the transfer into another currency (FB_Buchung.BuchKennz) */

  find last FO_Zahlung
    where FO_Zahlung.Firma = {firma/fbbuchu.fir pACConnectionSvc:prpcCompany}
      and FO_Zahlung.Konto = piKunde
      and can-find (FB_Buchung
                    where FB_Buchung.FB_Buchung_Obj = FO_Zahlung.FB_Buchung_Obj
                      and FB_Buchung.BuchHerkunft  <> 'X':U
                      and FB_Buchung.Stornonummer   = 0
                      and FB_Buchung.BuchKennz     <> {&pa_FB_OITransferTax_Posting}
                      and FB_Buchung.BuchKennz     <> {&pa_FB_OITransfer_Posting})
    use-index Konto
    no-lock no-error.

  return (if available FO_Zahlung then
            FO_Zahlung.BelegDatum
          else
            ?).
&ELSE
  return ?.
&ENDIF

end function. /* dFindeLetzteZahlung */

/* _UIB-CODE-BLOCK-END */
&ANALYZE-RESUME

