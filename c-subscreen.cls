@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.docking.c-subscreen.cls",
Documentation  =
"

",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).

USING of1.cclasses.components.docking.c-subscreen.
USING of1.cclasses.components.docking.c-subscreen-handler.

USING of1.cclasses.components.c-container.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.c-screen.
USING of1.cclasses.c-session.
USING of1.cclasses.components.desktop.c-desktop.

USING of1.cclasses.components.base.i-container.

USING of1.cclasses.components.extra.c-parameter.

USING of1.cclasses.components.events.c-custom-events.

USING of1.cclasses.components.desktop.ribbon.c-ribbon-tab.

USING of1.cclasses.components.desktop.c-component-menu-handler.

USING of1.cclasses.widgets.iw-frame.

CLASS of1.cclasses.components.docking.c-subscreen
  INHERITS c-container
  IMPLEMENTS i-container:
    
  DEFINE PROTECTED TEMP-TABLE tt-container
    FIELD oContainer    AS Progress.Lang.Object
    FIELD oLinkObj      AS Progress.Lang.Object
    FIELD iSort         AS INTEGER 
    FIELD bExplicitLink AS LOGICAL INITIAL FALSE
    INDEX iSort IS PRIMARY iSort
  .
  
  DEFINE PUBLIC PROPERTY oSubsHandler AS CLASS c-subscreen-handler NO-UNDO
    GET.
    PRIVATE SET.
  
  DEFINE PUBLIC PROPERTY oParentSubscreen AS CLASS c-subscreen NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PROTECTED PROPERTY cScreenAfterWinDisplayHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenSetModeBeforeHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenSetModeAfterHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenBeforeReturnHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenRecordChangedHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenBeforeAssignRecordCallHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenAfterAssignRecHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenDeleteRecBeforeHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenBeforeDeleteRecordCallHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenDeleteRecAfterHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cScreenResizedHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cLinkChangedHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cCallBackHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED PROPERTY cAfterInitHook AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PUBLIC PROPERTY cBeforeCloseHook AS CHARACTER NO-UNDO
    GET.
    PROTECTED SET.
  
  DEFINE PUBLIC PROPERTY cInstanceKey AS CHARACTER  NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY cLocation AS CHARACTER  NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY lUnique AS LOGICAL NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY lShowLink AS LOGICAL NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY lCanPin AS LOGICAL NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY lForceMinSize AS LOGICAL NO-UNDO
    GET.
    PRIVATE SET.
    
  DEFINE PUBLIC PROPERTY cAllowedCloseModes AS CHARACTER NO-UNDO
    GET.
    SET.
    
  DEFINE PROTECTED VARIABLE oLastLinkObj AS CLASS c-container NO-UNDO.
    
  DEFINE PUBLIC PROPERTY lLinked AS LOGICAL NO-UNDO  INITIAL ?
    GET.
    SET (INPUT pl-linked AS LOGICAL):
      DEFINE VARIABLE o-Container AS CLASS c-container NO-UNDO.
      DEFINE VARIABLE o-LinkObj   AS CLASS c-container NO-UNDO.
      DEFINE VARIABLE l-LinkedOld AS LOGICAL           NO-UNDO.
      DEFINE VARIABLE c-i         AS CHARACTER               NO-UNDO.
      
      l-linkedOld = lLinked.
      
      IF lLinked <> pl-linked THEN DO:
        lLinked = pl-linked.
        oLastLinkObj = ?.
        FOR EACH tt-container WHERE tt-container.bExplicitLink = FALSE:
          o-Container = CAST(tt-container.oContainer, c-container) NO-ERROR.
          IF VALID-OBJECT(o-Container) THEN DO:
            IF pl-linked OR l-linkedOld = ? THEN /* if not yet set, initialize data anyway */
              o-LinkObj = CAST(tt-container.oLinkObj, c-container) NO-ERROR.
            ELSE
              o-LinkObj = ?.
            IF o-LinkObj = o-Container THEN DO:
              o-LinkObj = ?.
              IF c-session:lDebugOrDevelop THEN DO:
                c-session:mMsgInfo("Subscreen: " + THIS-OBJECT:cName + CHR(10) +
                                   "Tried to link container '" + o-Container:cName + "' to itself!" + CHR(10) +
                                   "Please check container-name(s) in Subscreen AND subscreen-links in Screen '" + oScreenObj:cName + "'",
                                   "Debug").
              END.
            END.
            oScreenObj:mSetContainerLink(o-Container, o-LinkObj, TRUE,
                            /* = if should not link, but link not set yet, initialize data anyway */
                           IF NOT pl-linked AND l-linkedOld = ? THEN TRUE ELSE FALSE).
            oLastLinkObj = o-LinkObj.
          END.
        END.
        
        IF l-linkedOld <> ? THEN DO:
           IF cLinkChangedHook <> "" THEN DO:
             mCallHookMethod(cLinkChangedHook).
           END.
        END.
        
        DEFINE  BUFFER B-child FOR tt-childComp.
        FOR EACH B-child:
          
          IF TYPE-OF(B-child.oComponent, of1.cclasses.components.c-stack-container) THEN DO:
            CAST(B-child.oComponent, of1.cclasses.components.c-stack-container):mSetLinkOverride(pl-linked, oLinkObj).
          END.
          
        END.
        
      END.
    END SET.
    
  DEFINE PUBLIC PROPERTY cTitle AS CHARACTER  NO-UNDO
    GET:
      DEFINE VARIABLE c-ret AS CHARACTER  NO-UNDO.
      c-ret = cTitle.
      IF NOT lLinked AND lShowLink THEN
        c-ret = c-ret + " " + of1.cclasses.repocache:mGetText("(unlinked)").
      RETURN c-ret.
    END GET.
    SET (INPUT pc-newTitle AS CHARACTER ):
      cTitle = pc-newTitle.
      IF VALID-OBJECT(oSubsHandler) THEN
        oSubsHandler:mSetSubscreenTitle(THIS-OBJECT, pc-newTitle).
    END SET.
    
  DEFINE PUBLIC PROPERTY cImage AS CHARACTER  NO-UNDO
    GET.
    SET (INPUT pc-newImage AS CHARACTER ):
       cImage = CV(pc-newImage).
       IF cImage <> "" THEN DO:
         IF cImage BEGINS "/" THEN
           cImage = SUBSTRING(cImage, 2).
         cImage = cv(SEARCH(cImage)).
         IF VALID-OBJECT(oSubsHandler) THEN
           oSubsHandler:mSetSubscreenImage(THIS-OBJECT, cImage).
       END.
    END SET.
    
  DEFINE PUBLIC PROPERTY lMustExist AS LOGICAL NO-UNDO
    GET.
    SET.
    
  DEFINE PUBLIC PROPERTY lCanClose AS LOGICAL NO-UNDO
    GET:
      IF lMustExist THEN RETURN FALSE.
      RETURN lCanClose.
    END GET.
    SET.
    
  DEFINE PUBLIC PROPERTY oFirstRibbonTab AS CLASS c-ribbon-tab NO-UNDO
    GET.
    SET.
    
  DEFINE PUBLIC PROPERTY oPreferredSource AS CLASS c-container NO-UNDO
    GET():
      IF VALID-OBJECT(oPreferredSource) THEN RETURN oPreferredSource.
      RETURN oLastLinkObj.
    END.
    PROTECTED SET.

  DEFINE PUBLIC PROPERTY cPackage       AS CHARACTER      NO-UNDO
    GET.
    PROTECTED SET.
    
  DEFINE PUBLIC PROPERTY cHookClass      AS CHARACTER      NO-UNDO
    GET.
    SET.
    

  CONSTRUCTOR PUBLIC c-subscreen( ph-BufCont AS HANDLE,  po-cobject AS CLASS c-component,  po-LinkObj AS CLASS c-container , pc-instanceKey AS CHARACTER , po-subsHandler AS CLASS c-subscreen-handler, po-parFrm AS CLASS iw-frame, pl-canClose AS LOGICAL):
    SUPER(ph-BufCont, po-Cobject).
    
    oRootObj = THIS-OBJECT.
    
    IF VALID-OBJECT(po-cobject) AND TYPE-OF(po-cobject, c-subscreen) THEN
      oParentSubscreen = CAST(po-cobject, c-subscreen).
    
    lCanClose  = pl-canClose.
    cPackage   = ph-BufCont::CPackage.
    cHookClass = cPackage + "." + ph-BufCont::CHookClass + "-c".
    
    cLinkChangedHook = ph-BufCont::ecLinkChanged.
    cCallBackHook    = ph-BufCont::ecCallBack.
    cAfterInitHook   = ph-BufCont::ecAfterInit.
    cBeforeCloseHook = ph-BufCont::ecBeforeClose.
    
    /* Screen-Hooks */
    cScreenAfterWinDisplayHook        = ph-BufCont::ecAfterWinDisplay.
    cScreenSetModeBeforeHook          = ph-BufCont::ecSetModeBefore.
    cScreenSetModeAfterHook           = ph-BufCont::ecSetModeAfter.
    cScreenBeforeReturnHook           = ph-BufCont::ecBeforeReturn.
    cScreenRecordChangedHook          = ph-BufCont::ecRecordChanged.
    cScreenBeforeAssignRecordCallHook = ph-BufCont::ecBeforeAssignRecordCall.
    cScreenAfterAssignRecHook         = ph-BufCont::ecAfterAssignRec.
    cScreenDeleteRecBeforeHook        = ph-BufCont::ecDeleteRecBefore.
    cScreenBeforeDeleteRecordCallHook = ph-BufCont::ecBeforeDeleteRecordCall.
    cScreenDeleteRecAfterHook         = ph-BufCont::ecDeleteRecAfter.
    cScreenResizedHook                = ph-BufCont::ecScreenResized.
  
    cTitle        = ph-BufCont::co_label.
    cImage        = ph-BufCont::cImage.
    cLocation     = ph-BufCont::cLocation.
    lMustExist    = ph-BufCont::cMandatory.
    lUnique       = ph-BufCont::cUnique.
    lShowLink     = ph-BufCont::cShowLink.
    lCanPin       = ph-BufCont::cCanPin.
    lForceMinSize = ph-BufCont::cForceMinSize.
    cAllowedCloseModes = "A,B,C,U".
    IF VALID-OBJECT(po-LinkObj) THEN DO:
      oLinkObj   = po-LinkObj.
      cLinkObjID = po-LinkObj:cID.
    END.
    ELSE DO:
      cLinkObjID = ph-BufCont::cLinkObj.
    END.
    cInstanceKey = pc-instanceKey.
    oSubsHandler = po-subsHandler.
    
    oParFrm = po-parFrm.
        
    IF c-session:lDebugOrDevelop AND c-session:hAppSrv = SESSION AND "-URL " + c-session:cRestserverURL <> c-session:cAppserverURL THEN DO:
      DYNAMIC-INVOKE("of1.entities.be-of1", "mInvalidateServerHookProcedures", cID).
    END.
    
    oHook = ?.
    oHook = DYNAMIC-NEW cHookClass (THIS-OBJECT) NO-ERROR.
        
  END CONSTRUCTOR.
                                                 
  DESTRUCTOR PUBLIC c-subscreen():
    DEFINE VARIABLE o-container AS CLASS c-container NO-UNDO.
    
    DELETE OBJECT oHook NO-ERROR.
    
    c-component-menu-handler:oInstance:mSubscreenDeleted(THIS-OBJECT).
    
    FOR EACH tt-container:
      o-container = CAST(tt-container.oContainer, c-container) NO-ERROR.
      IF VALID-OBJECT(o-container) THEN DO:
        c-desktop:mRemoveContainerMenu(o-container).
        DELETE OBJECT o-container.
      END.
      DELETE tt-container.
    END.
    
    FOR EACH tt-childComp:
      DELETE OBJECT tt-childComp.oComponent NO-ERROR.
      DELETE tt-childComp NO-ERROR.
    END.
    
  END DESTRUCTOR.
  
  
  METHOD PROTECTED OVERRIDE VOID mCreComponents(INPUT ph-BufCont AS HANDLE, INPUT po-cobject AS CLASS c-component):
    IF VALID-HANDLE(ph-BufCont) THEN DO:
      SUPER:mCreComponents(ph-BufCont, po-cobject).
      cProcName   = (IF LENGTH(cPackage) > 0 THEN REPLACE(cPackage, ".", "/") + "/" ELSE "") + ph-BufCont::CProcName.
    END.
  END METHOD.
  
  
  METHOD PUBLIC VOID mClose():
    IF VALID-OBJECT(oSubsHandler) THEN oSubsHandler:mRemoveSubscreen(THIS-OBJECT).
  END METHOD.
  
  
  METHOD PUBLIC OVERRIDE VOID mCallBack (INPUT po-ScreenObj AS CLASS c-screen , INPUT po-Param AS CLASS c-parameter ):
    mSetFocus().
    IF cCallBackHook <> "" THEN DO:
      po-param:oVal("SendScrObj", po-ScreenObj).
      mCallHookMethod(cCallBackHook, po-param).
    END.
  END METHOD.


  METHOD PUBLIC OVERRIDE c-component mGetObject(INPUT pc-ObjName AS CHARACTER):
    RETURN oScreenObj:mGetObject(pc-ObjName, THIS-OBJECT).
  END METHOD.
  
  
  METHOD PUBLIC c-component mGetObject(INPUT pc-ObjName AS CHARACTER, INPUT po-parCont AS CLASS c-container):
    RETURN oScreenObj:mGetObject(pc-ObjName, po-parCont).
  END METHOD.
  
  
  METHOD PUBLIC c-component mGetObject(INPUT pc-ObjName AS CHARACTER, INPUT pc-parContName AS CHARACTER):
    DEFINE VARIABLE o-parCont AS CLASS c-container NO-UNDO.
    o-parCont = CAST(oScreenObj:mGetObject(pc-parContName, THIS-OBJECT), c-container) NO-ERROR.
    IF VALID-OBJECT(o-parCont) THEN
      RETURN oScreenObj:mGetObject(pc-ObjName, o-parCont).
    RETURN ?.
  END METHOD.
  
  
  METHOD PUBLIC c-component mGetCObjectId(INPUT pc-ID AS CHARACTER):
    RETURN oScreenObj:mGetCObjectId(pc-ID, THIS-OBJECT).
  END METHOD.
  
  
  METHOD PUBLIC c-component mGetCObjectId(INPUT pc-ID AS CHARACTER, INPUT po-parCont AS CLASS c-container):
    RETURN oScreenObj:mGetCObjectId(pc-ID, po-parCont).
  END METHOD.
  
  
  METHOD PUBLIC OVERRIDE VOID mSubContainerInitialized(INPUT po-container AS CLASS c-container):
    CREATE tt-container.
    ASSIGN
      tt-container.oContainer = po-container
      tt-container.iSort      = po-container:iSort
    .
    IF po-container:cLinkObjID = "" THEN DO:
      tt-container.oLinkObj = oLinkObj.
    END.
    ELSE DO:
      tt-container.bExplicitLink = TRUE.
    END.
    
  END METHOD.
  
  
  METHOD PROTECTED OVERRIDE VOID mCreFrm (hbSysCont AS HANDLE):
    SUPER:mCreFrm(hbSysCont).

    IF TYPE-OF(oParObj, of1.cclasses.components.docking.c-subscreen-container) THEN  
      oFrm:setBGColorRGB(c-screen:themeScreenBGColor).
    ELSE
      oFrm:setBGColorRGB(c-screen:themeSubscreenBGColor).
    
    oFrm:setVisible(FALSE).
  END METHOD.
  
  
  METHOD PUBLIC OVERRIDE LOGICAL mInitObj():
    DEFINE VARIABLE oCont AS CLASS c-container NO-UNDO.
    
    IF NOT VALID-OBJECT(oLinkObj) AND cLinkObjID <> "" THEN DO:
      IF VALID-OBJECT(oParentSubscreen) THEN
        oLinkObj = CAST(oScreenObj:mGetCObjectId(cLinkObjID), c-container) NO-ERROR.
      ELSE
        oLinkObj = CAST(oScreenObj:mGetCObjectId(cLinkObjID), c-container) NO-ERROR.
    END.
    SUPER:mInitObj().
    
    FOR EACH tt-container WHERE tt-container.bExplicitLink = TRUE:
      CAST(tt-container.oContainer, c-container):mEnable() NO-ERROR.
    END.
    
    c-component-menu-handler:oInstance:mSubScreenCreated(THIS-OBJECT).
    IF VALID-OBJECT(oSubsHandler) THEN oSubsHandler:mInitSubScreen(THIS-OBJECT, oParentSubscreen).
    oScreenObj:mInitializeSubscreens(THIS-OBJECT).
    c-custom-events:mFireEvent("SUBSCREEN-" + cNAME + "-Initialized", THIS-OBJECT, oScreenObj).
    
    IF cAfterInitHook <> "" THEN DO:
      mCallHookMethod(cAfterInitHook).
    END.
    
    FOR EACH tt-container:
      oCont = CAST(tt-container.oContainer, c-container) NO-ERROR.
      IF of1.cclasses.components.desktop.c-desktop:mHasContainerMenu(oCont) THEN DO:
        oPreferredSource = oCont.
        LEAVE.
      END.
    END.
    

  END METHOD.
  
  
  METHOD PUBLIC VOID mRestartedFromCache():
    IF cCreateObjHook <> "" THEN DO:  
      mCallHookMethod(cCreateObjHook).
    END.
    IF cAfterInitHook <> "" THEN DO:
      mCallHookMethod(cAfterInitHook).
    END.
  END METHOD.
  
  
  METHOD PROTECTED OVERRIDE CLASS c-component mCreateChildComponent(INPUT ph-bufCont AS HANDLE, INPUT oParentComponent AS CLASS c-component):
    DEFINE VARIABLE h-bSub AS HANDLE NO-UNDO.
    
    IF ph-bufCont::Ctype = "Subscreen-Link" THEN DO:
      
      IF ph-bufCont::cAutoStart = TRUE THEN
        oScreenObj:mCreateSubscreen(ph-bufCont, THIS-OBJECT, FALSE).
        
    END.
    ELSE DO:
      
      RETURN SUPER:mCreateChildComponent(ph-bufCont, oParentComponent).
      
    END.
    
    RETURN ?.
  END METHOD.

  METHOD PROTECTED OVERRIDE VOID mCreateContainerMenu():
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID mComponentMenuItemChoosen(INPUT oMenuItem AS CLASS of1.cclasses.components.c-menu-item):
  END METHOD.
  
  
  METHOD PUBLIC VOID mDelegateFocus():
    FIND FIRST tt-container WHERE VALID-OBJECT(tt-container.oContainer) NO-LOCK NO-ERROR.
    IF AVAILABLE tt-container THEN DO:
      CAST(tt-container.oContainer, c-container):mSetFocus().
    END.
  END METHOD.
  
  
  METHOD PUBLIC OVERRIDE c-component mSetFocus():
    mDelegateFocus().
    IF VALID-OBJECT(oSubsHandler) THEN oSubsHandler:mSetSubscreenFocus(THIS-OBJECT).
  END METHOD.
  
  
  METHOD OVERRIDE PUBLIC VOID mReposition (cdbfiles AS CHARACTER, crowidlist AS CHARACTER):
  END METHOD.
  
  
  METHOD PUBLIC CLASS c-container mGetContainerLinkedTo(oSourceContainer AS CLASS c-container):
    DEFINE VARIABLE oCont AS CLASS c-container NO-UNDO.
    FIND FIRST tt-container WHERE tt-container.oLinkObj = oSourceContainer NO-LOCK NO-ERROR.
    oCont = CAST(tt-container.oContainer, c-container) NO-ERROR.
    RETURN oCont.
  END METHOD.
  
  
  METHOD PUBLIC VOID mInvokeAfterWinDisplayScreenHook():
    IF cScreenAfterWinDisplayHook <> "" THEN DO:
      mCallHookMethod(cScreenAfterWinDisplayHook).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeSetModeBeforeScreenHook(oParam AS c-parameter):
    IF cScreenSetModeBeforeHook <> "" THEN DO:
      mCallHookMethod(cScreenSetModeBeforeHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeSetModeAfterScreenHook(oParam AS c-parameter):
    IF cScreenSetModeAfterHook <> "" THEN DO:
      mCallHookMethod(cScreenSetModeAfterHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeBeforeReturnScreenHook(oParam AS c-parameter):
    IF cScreenBeforeReturnHook <> "" THEN DO:
      mCallHookMethod(cScreenBeforeReturnHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeRecordChangedScreenHook(oParam AS c-parameter):
    IF cScreenRecordChangedHook <> "" THEN DO:
      mCallHookMethod(cScreenRecordChangedHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeBeforeAssignRecordCallScreenHook(oParam AS c-parameter):
    IF cScreenBeforeAssignRecordCallHook <> "" THEN DO:
      mCallHookMethod(cScreenBeforeAssignRecordCallHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeAfterAssignRecScreenHook(oParam AS c-parameter):
    IF cScreenAfterAssignRecHook <> "" THEN DO:
      mCallHookMethod(cScreenAfterAssignRecHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeDeleteRecBeforeScreenHook(oParam AS c-parameter):
    IF cScreenDeleteRecBeforeHook <> "" THEN DO:
      mCallHookMethod(cScreenDeleteRecBeforeHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeBeforeDeleteRecordCallScreenHook(oParam AS c-parameter):
    IF cScreenBeforeDeleteRecordCallHook <> "" THEN DO:
      mCallHookMethod(cScreenBeforeDeleteRecordCallHook, oParam).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeDeleteRecAfterScreenHook():
    IF cScreenDeleteRecAfterHook <> "" THEN DO:
      mCallHookMethod(cScreenDeleteRecAfterHook).
    END.
  END METHOD. 
  
  
  METHOD PUBLIC VOID mInvokeScreenResizedScreenHook():
    IF cScreenResizedHook <> "" THEN DO:
      mCallHookMethod(cScreenResizedHook).
    END.
  END METHOD. 
  

END CLASS.
