@OF-1 FILE(/*----------------------------------------------------------*/
Ident          = "of1.cclasses.components.c-kendomap.cls",
Documentation  =
"

",
DeveloperNotes =
"

"
/*----------------------------------------------------------------------*/).

USING Progress.Json.ObjectModel.JsonArray.
USING Progress.Json.ObjectModel.JsonObject.
USING of1.cclasses.components.base.c-component.
USING of1.cclasses.components.base.c-kendo.
USING of1.cclasses.widgets.iw-kendo.
USING of1.datatypes.color.
USING of1.datatypes.geolocation.
USING of1.datatypes.route.
USING t4p.skin-client.JS-COMPONENT.
USING t4p.skin-client.JS-OBJECT.
USING of1.cclasses.c-session FROM PROPATH.


CLASS of1.cclasses.components.c-kendomap
  INHERITS c-kendo:


  DEFINE PROTECTED VARIABLE cChooseHook         AS CHARACTER NO-UNDO.
  DEFINE PROTECTED VARIABLE cValueChangedHook   AS CHARACTER NO-UNDO.

  /**
   * Temp-Table which contains all marker
   */
  DEFINE PRIVATE TEMP-TABLE ttMarkers
    FIELD iID         AS INTEGER
    FIELD marker      AS Progress.Lang.Object
    INDEX iID AS UNIQUE PRIMARY iID
  .

  /**
   * Temp-Table which contains all marker
   */
  DEFINE PRIVATE TEMP-TABLE ttBubbles
    FIELD oLoc    AS Progress.Lang.Object
    FIELD iSize   AS INTEGER
    FIELD iIndex  AS INTEGER
  .

  DEFINE PRIVATE VARIABLE iLastBubbleIdx AS INTEGER NO-UNDO INITIAL -1.
  /**
   * Purpose: KenoMap urlTemplate for Google Maps hybrid
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_HYBRID AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=y&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps roads only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_ROADS_ONLY AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=h&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps standard roadmap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_STANDARD_ROADMAP AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=m&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps terrain
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_TERRAIN AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=p&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps altered roadmap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_ALTERED_ROADMAP AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=r&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps statellite only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_SATELLITE_ONLY AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=s&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for Google Maps terrain only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_GOOGLE_TERRAIN_ONLY AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.google.com/vt/lyrs=t&x=#= x #&y=#= y #&z=#= zoom #" GET.

  /**
   * Purpose: KenoMap urlTemplate for OpenStreetMap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY URL_TEMPLATE_OSM AS CHARACTER NO-UNDO INITIAL "http://#= subdomain #.tile.openstreetmap.org/#= zoom #/#= x #/#= y #.png" GET.

  /**
   * Purpose: KenoMap subdomains for Google maps
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY SUBDOMAINS_GOOGLE AS CHARACTER NO-UNDO INITIAL "mt,mt0,mt1,mt2,mt3" GET.

  /**
   * Purpose: KenoMap subdomains for OpenStreetMap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY SUBDOMAINS_OSM AS CHARACTER NO-UNDO INITIAL "a,b,c" GET.

  /**
   * Purpose: KenoMap attribution for Google Maps
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY ATTRIBUTION_GOOGLE AS CHARACTER NO-UNDO INITIAL '&copy; Google <a href="https://www.google.com/intl/de_de/help/terms_maps.html">Nutzungsbedingungen</a>' GET.

  /**
   * Purpose: KenoMap attribution for OpenStreetMap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY ATTRIBUTION_OSM AS CHARACTER NO-UNDO INITIAL '&copy; <a href="http://osm.org/copyright">OpenStreetMap contributors</a>' GET.

  /**
   * Purpose: KenoMap marker shape pin
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY MARKER_SHAPE_PIN AS CHARACTER NO-UNDO INITIAL "pin" GET.

  /**
   * Purpose: KenoMap marker shape pinTarget
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY MARKER_SHAPE_PINTARGET AS CHARACTER NO-UNDO INITIAL "pinTarget" GET.

  /**
   * Purpose: KenoMap type for google hybrid
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-HYBRID AS CHARACTER NO-UNDO INITIAL "googleHybrid" GET.

  /**
   * Purpose: KenoMap type for google roads only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-ROADS-ONLY AS CHARACTER NO-UNDO INITIAL "googleRoadsOnly" GET.

  /**
   * Purpose: KenoMap type for google standard roadmap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-STANDARD-ROADMAP AS CHARACTER NO-UNDO INITIAL "googleStandardRoadmap" GET.

  /**
   * Purpose: KenoMap type for google terrain
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-TERRAIN AS CHARACTER NO-UNDO INITIAL "googleTerrain" GET.

  /**
   * Purpose: KenoMap type for google altered roadmap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-ALTERED-ROADMAP AS CHARACTER NO-UNDO INITIAL "googleAlteredRoadmap" GET.

  /**
   * Purpose: KenoMap type for google satellite only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-SATELLITE-ONLY  AS CHARACTER NO-UNDO INITIAL "googleSatelliteOnly" GET.

  /**
   * Purpose: KenoMap type for google terrain only
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GOOGLE-TERRAIN-ONLY   AS CHARACTER NO-UNDO INITIAL "googleTerrainOnly" GET.

  /**
   * Purpose: KenoMap type for openstreetmap
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-OPENSTREETMAP AS CHARACTER NO-UNDO INITIAL "osm" GET.

  /**
   * Purpose: KenoMap type for bing
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-BING AS CHARACTER NO-UNDO INITIAL "bing" GET.

  /**
   * Purpose: KenoMap type for geojson
   * Notes:
   */
  DEFINE PUBLIC STATIC PROPERTY cTYPE-GEOJSON AS CHARACTER NO-UNDO INITIAL "geo" GET.

  /**
   * Purpose: ID used for marker identification.
   * Notes: DON'T use the set. It is incrementing on get.
   */
  DEFINE PRIVATE PROPERTY iMarkerID AS INTEGER NO-UNDO
    GET():
      iMarkerID = iMarkerID + 1.
      RETURN iMarkerID.
    END.
    SET.

  /**
   * Purpose: Specifies if the tooltip will be hidden when mouse leaves the target element.
   * Notes: If set to false a close button will be shown within tooltip. If set to false, showAfter is specified and
   *        the showOn is set to "mouseenter" the Tooltip will be displayed after the given timeout even if the element
   *        is no longer hovered.
   */
  DEFINE PUBLIC PROPERTY lMARKER-DEFAULT-TOOLTIP-AUTOHIDE AS LOGICAL NO-UNDO
    GET.
    SET(plMARKER-DEFAULT-TOOLTIP-AUTOHIDE AS LOGICAL):
      lMARKER-DEFAULT-TOOLTIP-AUTOHIDE = plMARKER-DEFAULT-TOOLTIP-AUTOHIDE.
      setOptions("markerDefaults", "tooltip", "autohide", lMARKER-DEFAULT-TOOLTIP-AUTOHIDE).
    END SET.

  /**
   * Purpose: The Api key
   * Notes: Designer only
   */
  DEFINE PUBLIC PROPERTY cAPI-KEY AS CHARACTER NO-UNDO
    GET.
    SET.


  /**
   * Purpose: The map type.
   * Notes: Designer only
   */
  DEFINE PUBLIC PROPERTY cMAP-TYPE AS CHARACTER NO-UNDO
    GET.
    SET.

  /**
   * Purpose: geojson file location
   * Notes: Designer only
   */
  DEFINE PUBLIC PROPERTY cURL AS CHARACTER NO-UNDO
    GET.
    SET.




  /**
   * Purpose: The map center.
   * Notes:
   */
  DEFINE PUBLIC PROPERTY oCENTER AS geolocation NO-UNDO
    GET():
      DEFINE VARIABLE cc AS CHARACTER NO-UNDO.
      cc = owKendo:call("center", "[]").

      RETURN NEW geolocation(ENTRY(1, cc), ENTRY(2, cc)).
    END GET.
    SET(poCENTER AS geolocation):
      DEFINE VARIABLE cc AS CHARACTER NO-UNDO.
      poCENTER:getJson():Write(cc).
      owKendo:call("center", "[" + cc + "]").
    END SET.

  /**
   * Purpose: The zoom
   * Notes:
   */
  DEFINE PUBLIC PROPERTY iZOOM AS INTEGER NO-UNDO
    GET():
      RETURN INTEGER(owKendo:call("zoom", "[]")).
    END GET.
    SET(piZOOM AS INTEGER):
      iZOOM = piZOOM.
      owKendo:call("zoom", "[" + STRING(piZOOM) + "]").
    END SET.


  /**
   * Purpose: NW corner of the current map view
   * Notes:
   */
  DEFINE PUBLIC PROPERTY oNW-CORNER-LOCATION AS geolocation NO-UNDO
    GET():
      DEFINE VARIABLE cc AS CHARACTER NO-UNDO.
      cc = owKendo:GET-CHILD("extent()"):GET-CHILD("nw"):CALL("toString", "[]").
/*      cc = owKendo:call("extent().nw:toString", "[]").*/


      RETURN NEW geolocation(ENTRY(1, cc, ","),ENTRY(2, cc, ",")).
    END GET.

   /**
   * Purpose: NW corner of the current map view
   * Notes:
   */
  DEFINE PUBLIC PROPERTY oSE-CORNER-LOCATION AS geolocation NO-UNDO
    GET():
      DEFINE VARIABLE cc AS CHARACTER NO-UNDO.
      cc = owKendo:GET-CHILD("extent()"):GET-CHILD("se"):CALL("toString", "[]").
/*      cc = owKendo:call("extent().se:toString", "[]").*/

      RETURN NEW geolocation(ENTRY(1, cc, ","),ENTRY(2, cc, ",")).
    END GET.


  /**
   * Purpose: The value field in bubble layer data
   * Notes:
   */
  DEFINE PRIVATE PROPERTY cBUBBLE-LAYER-VALUEFIELD AS CHARACTER NO-UNDO INITIAL "val"
    GET.

   /**
   * Purpose: The location field in bubble layer data
   * Notes:
   */
  DEFINE PRIVATE PROPERTY cBUBBLE-LAYER-LOCATIONFIELD AS CHARACTER NO-UNDO INITIAL "loc"
    GET.

  /**
   * Purpose: Initialize a new object, this will be called from child classes or internally for creation.
   * Notes:
   *
   * @param ph-BufCont : handle
   * @param po-ccontainer : c-component
   */
  CONSTRUCTOR PUBLIC c-kendomap(ph-BufCont AS HANDLE, po-ccontainer AS CLASS c-component):
    SUPER(ph-BufCont,  po-ccontainer).
  END CONSTRUCTOR.

  METHOD PROTECTED OVERRIDE JsonObject getInitOptions(ph-BufCont AS HANDLE):
    DEFINE VARIABLE oOptions AS JsonObject NO-UNDO.

    owKendo:ADD-DEPENDENCY('../mapMarkerExtension').
    
    cMAP-TYPE = ph-BufCont::cSubType.
    cAPI-KEY = ph-BufCont::cUserChar1.
    cUrl = ph-BufCont::co_initial.

    lLOADED = TRUE.

    oOptions = NEW JsonObject().
    oOptions:add("layers", createLayersJson()).

    RETURN oOptions.
  END METHOD.

  /**
   * Purpose: Creates the json used for map layers
   * Notes:
   * @return JsonArray layers json
   */
  METHOD PRIVATE JsonArray createLayersJson():
    DEFINE VARIABLE oArray        AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oArray2       AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oObject       AS JsonObject NO-UNDO.
    DEFINE VARIABLE oObject2      AS JsonObject NO-UNDO.
    DEFINE VARIABLE oObject3      AS JsonObject NO-UNDO.
    DEFINE VARIABLE cURLTemplate  AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cAttribution  AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE cSubdomains   AS CHARACTER  NO-UNDO.

    DEFINE BUFFER bttBubbles FOR ttBubbles.

    oArray = NEW JsonArray().

    oObject = NEW JsonObject().
    /* Main Map Layer */
    IF cMAP-TYPE = cTYPE-BING THEN DO:
      oObject:Add("type", "bing").
      oObject:Add("key", cAPI-KEY).
    END.
    ELSE IF cMAP-TYPE = cTYPE-GEOJSON THEN DO:
      oObject:Add("read", cURL).
      oObject2 = NEW JsonObject().
      oObject2:Add("type", "geojson").
      oObject2:Add("transport", oObject).

      oObject = NEW JsonObject().
      oObject:Add("type", "shape").
      oObject:Add("dataSource", oObject2).

    END.
    ELSE DO:
      CASE cMAP-TYPE:
        WHEN cTYPE-GOOGLE-HYBRID THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_HYBRID.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-SATELLITE-ONLY THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_SATELLITE_ONLY.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-TERRAIN-ONLY THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_TERRAIN_ONLY.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-TERRAIN THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_TERRAIN.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-ALTERED-ROADMAP THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_ALTERED_ROADMAP.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-STANDARD-ROADMAP THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_STANDARD_ROADMAP.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-GOOGLE-ROADS-ONLY THEN DO:
          cAttribution = ATTRIBUTION_GOOGLE.
          cURLTemplate = URL_TEMPLATE_GOOGLE_ROADS_ONLY.
          cSubdomains = SUBDOMAINS_GOOGLE.
        END.
        WHEN cTYPE-OPENSTREETMAP THEN DO:
          cAttribution = ATTRIBUTION_OSM.
          cURLTemplate = URL_TEMPLATE_OSM.
          cSubdomains = SUBDOMAINS_OSM.
        END.
      END CASE.

      oObject:Add("type", "tile").
      oObject:Add("urlTemplate", cURLTemplate).
      oObject:Add("attribution", cAttribution).
      oObject:Add("subdomains", listToJsonArray(cSubdomains,",")).
    END.
    oArray:Add(oObject).

    /* bubble layer */
    oArray2 = NEW JsonArray().
    FOR EACH bttBubbles:
      oObject = NEW JsonObject().
      oObject:Add(cBUBBLE-LAYER-LOCATIONFIELD, CAST(bttBubbles.oLoc, geolocation):getJson()).
      oObject:Add(cBUBBLE-LAYER-VALUEFIELD, bttBubbles.iSize).
      oArray2:Add(oObject).
    END.

    oObject2 = NEW JsonObject().
    oObject2:add("data", oArray2).

    oObject = NEW JsonObject().
    oObject:Add("type", "bubble").
    oObject:Add("locationField", cBUBBLE-LAYER-LOCATIONFIELD).
    oObject:Add("valueField", cBUBBLE-LAYER-VALUEFIELD).
    oObject:Add("dataSource", oObject2).

    oObject2 = NEW JsonObject().
    oObject2:add("color", "#00f").
    oObject2:add("opacity", 0.5).
    oObject3 = NEW JsonObject().
    oObject3:Add("fill", oObject2).
    oObject:Add("style", oObject3).

    oArray:Add(oObject).

    /* Shape layer */
    oObject2 = NEW JsonObject().
    oObject = NEW JsonObject().
    oObject:Add("color", "red").
    oObject:Add("width", 2).
    oObject:Add("opacity", 1).
    oObject2:Add("stroke", oObject).

    oObject = NEW JsonObject().
    oObject:Add("type", "shape").
    oObject:Add("dataSource", NEW JsonObject()).
    oObject:Add("style", oObject2).
    oArray:Add(oObject).
    RETURN oArray.
  END METHOD.

  /**
   * Purpose: Creates the json used for map markers
   * Notes:
   * @return JsonArray markers json
   */
  METHOD PRIVATE JsonArray createMarkersJson():
    DEFINE VARIABLE oArray        AS JsonArray  NO-UNDO.
    DEFINE VARIABLE oObject       AS JsonObject NO-UNDO.

    DEFINE BUFFER bTTMarkers FOR ttMarkers.
    oArray = NEW JsonArray().

    FOR EACH bTTMarkers:
      oArray:Add(CAST(bTTMarkers.marker, JsonObject)).
    END.

    RETURN oArray.
  END METHOD.

  /**
   * Purpose: Create a marker json
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @return JsonObject Marker object
   */
  METHOD PRIVATE JsonObject constructMarker(oLocation AS geolocation, cToolTipText AS CHARACTER):
    DEFINE VARIABLE oMarker   AS JsonObject NO-UNDO.
    DEFINE VARIABLE oTooltip  AS JsonObject NO-UNDO.

    /* Build marker and marker tooltip */
    oTooltip = NEW JsonObject().
    oTooltip:Add("content", cToolTipText).

    oMarker = NEW JsonObject().
    oMarker:Add("location", oLocation:getJson()).
    oMarker:Add("tooltip", oTooltip).

    RETURN oMarker.
  END METHOD.


  /**
   * Purpose: Create a marker json
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @return JsonObject Marker object
   */
  METHOD PRIVATE JsonObject constructMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER):
    DEFINE VARIABLE oMarker   AS JsonObject NO-UNDO.

    oMarker = constructMarker(oLocation, cToolTipText).
    oMarker:add("shape", cShape).

    RETURN oMarker.
  END METHOD.


  /**
   * Purpose: Create a marker json
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @param cLabel : CHARACTER The permanent label.
   * @return JsonObject Marker object
   */
  METHOD PRIVATE JsonObject constructMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER, cLabel AS CHARACTER):
    DEFINE VARIABLE oMarker   AS JsonObject NO-UNDO.

    oMarker = constructMarker(oLocation, cToolTipText).
    oMarker:add("shape", cShape).
    oMarker:Add("drawnLabel", cLabel).
    

    RETURN oMarker.
  END METHOD.
  
  
  /**
   * Purpose: Create a marker json
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @param cLabel : CHARACTER The permanent label.
   * @param cLabelColor : CHARACTER The label color
   * @return JsonObject Marker object
   */
  METHOD PRIVATE JsonObject constructMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER, cLabel AS CHARACTER, cLabelColor AS CHARACTER):
    DEFINE VARIABLE oMarker   AS JsonObject NO-UNDO.

    oMarker = constructMarker(oLocation, cToolTipText).
    oMarker:add("shape", cShape).
    oMarker:Add("drawnLabel", cLabel).
    oMarker:Add("labelColor", cLabelColor).
    

    RETURN oMarker.
  END METHOD.




  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param oLocation : The marker
   * @return The id of this object
   */
  METHOD PRIVATE INTEGER addMarker(oMarker AS JsonObject):
    DEFINE VARIABLE iID     AS INTEGER    NO-UNDO.
    DEFINE VARIABLE cJson   AS CHARACTER  NO-UNDO.

    DEFINE VARIABLE oJS     AS iw-kendo NO-UNDO.

    DEFINE BUFFER bttMarkers FOR ttMarkers.

    oMarker:Write(cJson).
    iID = iMarkerID.

    CREATE bttMarkers.
    ASSIGN
      bttMarkers.iID = iID
      bttMarkers.marker = oMarker
    .

    oJS = owKendo:GET-CHILD("markers").
    oJS:CALL("add", "[" + cJson + "]").
    
/*    owKendo:call("markers:add", "[" + cJson + "]").*/

    RETURN iID.
  END METHOD.

  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param dLat : DECIMAL latitude
   * @param dLng : DECIMAL longitude
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(dLat AS DECIMAL, dLng AS DECIMAL, cToolTipText AS CHARACTER):
    RETURN addMarker(constructMarker(NEW geolocation(dLat, dLng), cToolTipText)).
  END METHOD.

  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param dLat : DECIMAL latitude
   * @param dLng : DECIMAL longitude
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(dLat AS DECIMAL, dLng AS DECIMAL, cToolTipText AS CHARACTER, cShape AS CHARACTER):
    RETURN addMarker(constructMarker(NEW geolocation(dLat, dLng), cToolTipText, cShape)).
  END METHOD.





  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(oLocation AS geolocation, cToolTipText AS CHARACTER):
    RETURN addMarker(constructMarker(oLocation, cToolTipText)).
  END METHOD.

  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER):
    RETURN addMarker(constructMarker(oLocation, cToolTipText, cShape)).
  END METHOD.


  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @param cLabel : CHARACTER The marker shape.
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER,cLabel AS CHARACTER):
    RETURN addMarker(constructMarker(oLocation, cToolTipText, cShape,cLabel)).
  END METHOD.
  
  
  /**
   * Purpose: Add a marker
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param cToolTipText : CHARACTER Content of the tooltip character
   * @param cShape : CHARACTER The marker shape.
   * @param cLabel : CHARACTER The marker label.
   * @param cLabelColor : CHARACTER The label color
   * @return The id of this object
   */
  METHOD PUBLIC INTEGER addMarker(oLocation AS geolocation, cToolTipText AS CHARACTER, cShape AS CHARACTER,cLabel AS CHARACTER, cLabelColor AS CHARACTER):
    RETURN addMarker(constructMarker(oLocation, cToolTipText, cShape,cLabel, cLabelColor)).
  END METHOD.

  /**
   * Purpose: Remove all markers
   * Notes:
   */
  METHOD PUBLIC VOID removeAllMarkers():
    DEFINE BUFFER bttMarkers FOR ttMarkers.

    FOR EACH bttMarkers:
      DELETE bttMarkers.
    END.

    owKendo:GET-CHILD("markers"):CALL("clear", "[]") NO-ERROR.
/*    owKendo:call("markers:clear", "[]").*/
  END METHOD.

  /**
   * Purpose: Remove all bubbles
   * Notes:
   */
  METHOD PUBLIC VOID removeAllBubbles():
    owKendo:GET-CHILD("layers"):GET-CHILD("1"):GET-CHILD("options"):CALL("type", "[~"bing~"]").
/*    owKendo:call("layers.1.options:type", "[~"bing~"]").*/
  END METHOD.

  /**
   * Purpose: Add a Bubble to Bubble layer
   * Notes:
   *
   * @param oLocation : geolocation Location
   * @param iSize : INTEGER Bubble size
   */
  METHOD PUBLIC VOID addBubble(oLocation AS geolocation, iSize AS INTEGER):
    DEFINE VARIABLE oJson     AS JsonObject NO-UNDO.
    DEFINE VARIABLE cJson     AS CHARACTER  NO-UNDO.

    DEFINE BUFFER bttBubbles FOR ttBubbles.

    iLastBubbleIdx = iLastBubbleIdx + 1.

    CREATE ttBubbles.
    ASSIGN
      ttBubbles.oLoc  = oLocation
      ttBubbles.iSize = iSize
      ttBubbles.iIndex = iLastBubbleIdx
    .

    oJson = NEW JsonObject().
    oJson:Add(cBUBBLE-LAYER-LOCATIONFIELD, oLocation:getJson()).
    oJson:Add(cBUBBLE-LAYER-VALUEFIELD, iSize).
    oJson:Write(cJson).

    owKendo:GET-CHILD("layers"):GET-CHILD("1"):GET-CHILD("dataSource"):CALL("add", "[" + cJson + "]").
/*    owKendo:call("layers.1.dataSource:add", "[" + cJson + "]").*/
  END METHOD.

  /**
   * Purpose: Add a route
   * Notes:
   *
   * @param oRoute : route The route which to add
   */
  METHOD PUBLIC VOID addRoute(oRoute AS route):
    DEFINE VARIABLE oJson   AS JsonArray  NO-UNDO.
    DEFINE VARIABLE cString AS CHARACTER  NO-UNDO.
    DEFINE VARIABLE iCnt    AS INTEGER    NO-UNDO.

    oJson = oRoute:getFeatureJson().

/*     Add route line*/
    oJson:GetJsonObject(1):write(cString).
    owKendo:GET-CHILD("layers"):GET-CHILD("2"):GET-CHILD("dataSource"):CALL("add", "[" + cString + "]").
/*    owKendo:call("layers.2.dataSource:add", "[" + cString + "]").*/
    /* Add route points */
    DO iCnt = 1 TO oJson:LENGTH - 1:
      addMarker(oJson:GetJsonObject(icnt + 1):getJsonArray("coordinates"):GetDecimal(2), oJson:GetJsonObject(icnt + 1):getJsonArray("coordinates"):GetDecimal(1),"").
    END.
  END METHOD.



  METHOD PROTECTED OVERRIDE CHARACTER getDependency():
    RETURN "../map-loader".
  END METHOD.

  METHOD PROTECTED OVERRIDE CHARACTER getComponentName():
    RETURN "kendoMap".
  END METHOD.

  METHOD PUBLIC OVERRIDE VOID eCHOOSE(oEventObject AS CLASS of1.cclasses.components.events.c-eventobject ):
    SUPER:eCHOOSE(oEventObject).

    DEFINE VARIABLE cEventName AS CHARACTER NO-UNDO.

    cEventName = oEventObject:cVal("EVENT-NAME").

    IF cChooseHook <> "" AND cEventName = "click" THEN mCallHookMethod(cChooseHook, oEventObject).
    IF cValueChangedHook <> "" AND (
      cEventName = "panEnd"     OR
      cEventName = "reset"      OR
      cEventName = "zoomEnd"
    ) THEN mCallHookMethod(cValueChangedHook, oEventObject).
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
    cValueChangedHook = ph-BufCont::ecValue-Changed.
    IF cChooseHook <> "" THEN owKendo:SUBSCRIBE("click").
    IF cValueChangedHook <> "" THEN DO:
      owKendo:SUBSCRIBE("panEnd").
      owKendo:SUBSCRIBE("reset").
      owKendo:SUBSCRIBE("zoomEnd").
    END.
  END METHOD.


/**
   * Purpose: Convert a cDelimiter separated list to an jsonarray
   * Notes:
   *
   * @param cList :  character The cDelimiter separated list
   * @param cDelimiter :  character Delimiter of the list
   * @return Progress.Json.ObjectModel.JsonArray resulting array
   */
  METHOD STATIC PUBLIC JsonArray listToJsonArray(cList AS CHARACTER, cDelimiter AS CHARACTER):
    DEFINE VARIABLE iCnt    AS INTEGER    NO-UNDO.
    DEFINE VARIABLE oArray  AS JsonArray  NO-UNDO.

    oArray = NEW JsonArray().
    DO icnt = 1 TO NUM-ENTRIES(cList, cDelimiter):
      oArray:Add(ENTRY(icnt, clist, cDelimiter)).
    END.

    RETURN oArray.
  END METHOD.


END CLASS.