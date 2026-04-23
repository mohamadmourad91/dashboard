@OF-1 FILE(/*----------------------------------------------------------*/
  ClassName    = "dashboard2",
  Package      = "proalpha",
  UserName     = "Mohanmad Mourad",
  CreationDate = "23/04/26",
  Remarks      = "Main dashboard coordinator using subscreens structure."
/*---------------------------------------------------------------------*/).

USING of1.cclasses.c-session.
USING of1.cclasses.components.*.
USING of1.cclasses.components.base.*.
USING of1.cclasses.components.extra.*.
USING of1.cclasses.components.events.*.
USING of1.cclasses.components.docking.*.

CLASS proalpha.screens.dashboard2-c INHERITS proalpha.screens.dashboard2-c-g:

    /* --- Shared State / Public Properties --- */
    DEFINE PUBLIC PROPERTY iJahrAktuell       AS INTEGER   NO-UNDO GET. SET.
    DEFINE PUBLIC PROPERTY iJahrVorher        AS INTEGER   NO-UNDO GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentRegion     AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentParentRegion AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentBranch     AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentBranchKey  AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentKundenNr   AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    DEFINE PUBLIC PROPERTY cCurrentKundenName AS CHARACTER NO-UNDO INITIAL "" GET. SET.
    
    DEFINE PUBLIC PROPERTY cMonatsListe AS CHARACTER NO-UNDO
        GET():
            RETURN "Jan,Feb,Mae,Apr,Mai,Jun,Jul,Aug,Sep,Okt,Nov,Dez".    
        END GET.

    DEFINE VARIABLE oStatistikBE AS CLASS proalpha.entities.be-ia_statistik NO-UNDO.

    CONSTRUCTOR dashboard2-c (oParObject AS CLASS c-screen):
        SUPER(oParObject).
        iJahrAktuell = YEAR(TODAY).
        iJahrVorher  = iJahrAktuell - 1.
    END CONSTRUCTOR.

    /* --- Refresh Orchestration --- */
    
    METHOD PUBLIC VOID mRefreshAllSubscreens():
        /* This method should be called whenever a filter changes */
        /* It finds all subscreen components and calls their mRefreshData() */
        
        DEFINE VARIABLE oSubscreen AS CLASS c-subscreen NO-UNDO.
        
        /* Note: Logic to iterate through subscreens depends on how they are hosted. 
           Usually they are in a c-subscreen-container. */
           
        /* Example: If using custom eventing */
        c-custom-events:mFireEvent("DASHBOARD-FilterChanged", THIS-OBJECT, THIS-OBJECT).
    END METHOD.

    /* --- Shared Business Entity --- */
    
    METHOD PUBLIC proalpha.entities.be-ia_statistik mGetStatistikBE():
        IF NOT VALID-OBJECT(oStatistikBE) THEN
            oStatistikBE = NEW proalpha.entities.be-ia_statistik().
        RETURN oStatistikBE.
    END METHOD.

    /* --- Back Button Logic (Shared) --- */
    
    METHOD PUBLIC OVERRIDE VOID Choose_obtBackRegion(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
        /* Logic similar to dashboard1 but updating central properties and calling refresh */
        IF cCurrentKundenNr <> "" THEN DO:
            ASSIGN cCurrentKundenNr = "" cCurrentKundenName = "".
        END.
        ELSE IF cCurrentBranch <> "" THEN DO:
            ASSIGN cCurrentBranch = "" cCurrentBranchKey = "".
        END.
        ELSE IF cCurrentRegion <> "" THEN DO:
            /* Hierarchical back logic for regions ... */
            cCurrentRegion = "". /* simplified for now */
        END.
        
        mRefreshAllSubscreens().
    END METHOD.

    /* --- Filter UI Events --- */
    
    METHOD PUBLIC OVERRIDE VOID CreateObj(oComp AS CLASS c-component, oParam AS CLASS c-parameter):
        /* Initialize UI values if any (e.g. ofi_iJahr) */
    END METHOD.

END CLASS.
