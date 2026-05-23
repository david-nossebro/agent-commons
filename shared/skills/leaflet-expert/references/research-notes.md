# Leaflet Expert Research Notes

This note captures the source-backed material behind `leaflet-expert`. Keep
`SKILL.md` concise and use this file for deeper background, example inventory,
and implementation reminders.

## Scope

- Leaflet 1.9.4 reference and official tutorial set
- React Leaflet v5.x docs and official examples
- Tile-policy and map UX guidance that materially affects implementation choices

## Source index

### Leaflet official docs and examples

| URL | Coverage |
|---|---|
| `https://leafletjs.com/reference.html` | Full API reference: Map, TileLayer, Marker, Popup, Tooltip, GeoJSON, controls, panes, events, CRS |
| `https://leafletjs.com/examples.html` | Official example index |
| `https://leafletjs.com/examples/quick-start/` | Basic setup, tile layers, markers, shapes, popups, events |
| `https://leafletjs.com/examples/mobile/` | Fullscreen mobile maps, geolocation, viewport guidance |
| `https://leafletjs.com/examples/custom-icons/` | Custom marker icon sizing and anchor tuning |
| `https://leafletjs.com/examples/accessibility/` | Marker labeling, keyboard defaults, decorative maps, testing guidance |
| `https://leafletjs.com/examples/geojson/` | `L.geoJSON`, styling, `pointToLayer`, `onEachFeature`, `filter` |
| `https://leafletjs.com/examples/choropleth/` | Data-driven polygon styling, hover state, info control, legend |
| `https://leafletjs.com/examples/layers-control/` | Layer groups, base layers, overlays, layers control |
| `https://leafletjs.com/examples/map-panes/` | Pane z-index management and click-through labels |
| `https://leafletjs.com/examples/overlays/` | Image, video, and SVG overlays |
| `https://leafletjs.com/examples/wms/wms.html` | WMS and TMS integration |
| `https://leafletjs.com/examples/crs-simple/crs-simple.html` | Non-geographic maps with `CRS.Simple` |
| `https://leafletjs.com/examples/zoom-levels/` | Zoom behavior and mental model |
| `https://leafletjs.com/examples/extending/extending-1-classes.html` | Class system and extension points |
| `https://leafletjs.com/examples/extending/extending-2-layers.html` | Custom layers |
| `https://leafletjs.com/examples/extending/extending-3-controls.html` | Custom handlers and controls |
| `https://leafletjs.com/plugins.html` | Plugin ecosystem overview |

### React Leaflet official docs and examples

| URL | Coverage |
|---|---|
| `https://react-leaflet.js.org/docs/start-introduction/` | Rendering model, immutable props, refs, context, lifecycle, SSR limitation |
| `https://react-leaflet.js.org/docs/start-installation/` | Installation, peer deps, TypeScript guidance |
| `https://react-leaflet.js.org/docs/start-setup/` | Setup checklist |
| `https://react-leaflet.js.org/docs/api-map/` | `MapContainer`, `useMap`, `useMapEvent`, `useMapEvents` |
| `https://react-leaflet.js.org/docs/api-components/` | Mutable and immutable prop behavior across components |
| `https://react-leaflet.js.org/docs/example-popup-marker/` | Minimal popup marker example |
| `https://react-leaflet.js.org/docs/example-events/` | Location and map events |
| `https://react-leaflet.js.org/docs/example-vector-layers/` | Shapes and vector layers |
| `https://react-leaflet.js.org/docs/example-other-layers/` | LayerGroup and FeatureGroup patterns |
| `https://react-leaflet.js.org/docs/example-layers-control/` | React layers control pattern |
| `https://react-leaflet.js.org/docs/example-draggable-marker/` | Stable event handlers, refs, draggable marker |
| `https://react-leaflet.js.org/docs/example-external-state/` | External state via map ref |
| `https://react-leaflet.js.org/docs/example-view-bounds/` | Bounds-first map setup and imperative fit |

### External sources with direct implementation impact

| URL | Why it matters |
|---|---|
| `https://operations.osmfoundation.org/policies/tiles/` | OSM tile usage rules and attribution requirements |
| `https://www.w3.org/WAI/tutorials/images/complex/` | Guidance for making complex, information-rich visuals understandable beyond the graphic itself |

## Official example inventory

### Leaflet examples

1. Quick Start
2. Leaflet on Mobile
3. Markers with Custom Icons
4. Accessible maps
5. Using GeoJSON with Leaflet
6. Interactive Choropleth Map
7. Layer Groups and Layers Control
8. Zoom levels
9. Non-geographical maps
10. WMS and TMS
11. Working with map panes
12. Overlays: Image, Video, SVG
13. Extending Leaflet: Class Theory
14. Extending Leaflet: Layers
15. Extending Leaflet: Handlers and Controls

### React Leaflet examples

1. Popup with Marker
2. Events
3. Vector Layers
4. Other Layers
5. Layers Control
6. Draggable Marker
7. External State
8. View Bounds

## Key implementation findings

### Foundation and setup

- A Leaflet map will appear blank if the container has no explicit height.
- React Leaflet still depends on Leaflet's CSS and runtime behavior; it does not
  replace Leaflet fundamentals.
- In TypeScript, import React Leaflet symbols from `react-leaflet` rather than
  sub-paths so types are available.
- React Leaflet is not SSR-safe by default because Leaflet touches the DOM at
  module load time.

### Tile layers and attribution

- Attribution is legally required for OSM and common commercial providers.
- OSM's public tile servers are acceptable for development and low-volume demos,
  but not a production default for heavier traffic.
- Use HTTPS tile URLs and do not hide or obscure the attribution control.

### Markers, popups, and overlays

- Interactive markers need clear non-visual labels via `alt` or `title`.
- Custom icons require careful `iconAnchor`, `popupAnchor`, and related offset
  tuning to avoid visual drift.
- Popups render HTML. Untrusted content must be sanitized or inserted as text.
- Tooltips are usually better than popups for lightweight labeling.
- Image, video, and SVG overlays are supported directly, but they still need
  thoughtful accessibility and interaction choices.

### GeoJSON, groups, panes, and controls

- `L.geoJSON` is the main path for styling and interacting with geographic data.
- `pointToLayer` is the key switch when point features should become
  CircleMarkers instead of standard Markers.
- `FeatureGroup` is preferable to plain `LayerGroup` when shared bounds or group
  events matter.
- Custom panes are the reliable way to control layer stacking, especially when
  labels should sit above geometry without intercepting clicks.
- Layers control cleanly models mutually exclusive basemaps plus independent
  overlays.

### React Leaflet-specific behavior

- `MapContainer` props are immutable after mount. Runtime map updates should go
  through hooks or refs, not prop changes.
- Stable handler objects matter because React Leaflet compares by reference.
- Refs are supported, but imperative mutations should not fight prop-driven
  state.
- The map instance can be hoisted into external React state when necessary, but
  that pattern should be used intentionally rather than by default.

### UX and accessibility

- Use a meaningful initial viewport or fit to data bounds instead of arbitrary
  coordinates.
- Disable scroll-wheel zoom on embedded maps when accidental zooming would harm
  page usability.
- Keep keyboard access on for interactive maps and remove decorative maps from
  the focus order entirely.
- Dense thematic maps should usually be paired with text, legends, summaries, or
  tables so the information is not trapped in a purely visual surface.
- Do not rely on color alone for thematic distinctions.
- Keep the basemap visually quieter than the data when the overlay carries the
  main message.
- Reveal detail progressively by zoom level or selection instead of showing every
  label and marker at once.
- Maintain clear selection, hover, and active states across both the map and any
  linked side panel or list UI.
- Treat loading, empty, and error states as part of the map UX, not an afterthought.

### Performance and scaling

- DOM markers are best for smaller, highly interactive point sets.
- For larger point sets, prefer `CircleMarker`, GeoJSON, and Canvas rendering.
- For very large point datasets, clustering or vector-style plugins are the more
  realistic path.
- Use `moveend` instead of `move` for expensive viewport-triggered work unless
  continuous updates are truly required.

## Practical decision rules

### Point rendering

| Situation | Default choice |
|---|---|
| A handful of clickable locations | `Marker` |
| Hundreds or low-thousands of points | `CircleMarker` or `GeoJSON` |
| Large datasets that overwhelm DOM markers | clustering, heatmaps, or vector-tile-oriented plugins |

### Viewport behavior

| Situation | Default choice |
|---|---|
| Known region or single city | explicit center and zoom |
| Data loaded dynamically | `fitBounds` to data extent |
| Single-region app where off-region panning is confusing | `setMaxBounds` with tuned viscosity |

### Interaction surface

| Situation | Default choice |
|---|---|
| Quick label or hint | tooltip |
| Rich, click-driven detail | popup |
| Decorative background map | non-interactive and removed from accessibility tree |

## Common pitfalls

| Pitfall | Better approach |
|---|---|
| No map height | Set explicit height through CSS or layout |
| Broken default marker icon assets | Configure Leaflet icon asset paths or use custom icons |
| Changing `MapContainer` props to update the live map | Use `useMap`, events, refs, or remount with `key` |
| TypeScript sub-path imports from React Leaflet | Import from `react-leaflet` |
| Rendering Leaflet during SSR | Load map code client-side only |
| Thousands of DOM markers | Switch to vector or clustered rendering |
| Unsanitized popup HTML | Sanitize or use text nodes |
| Hidden attribution | Keep attribution visible and compliant |
| Decorative map left focusable | Make it inert or otherwise non-interactive |
| Label tiles intercepting clicks | Put them in a pane with `pointer-events: none` |

## Notes for future maintenance

- If React Leaflet versioning shifts, re-check the official installation and API
  pages before updating the skill's version-sensitive guidance.
- If a task relies heavily on plugins such as marker clustering, vector grids, or
  custom CRS support, supplement this note with the plugin's current official
  docs before implementation.
