---
name: leaflet-expert
description: >
  Research, design, implement, and debug Leaflet and React Leaflet maps. Use
  when building or fixing interactive web maps, choosing between markers and
  layers, handling GeoJSON, bounds, panes, controls, popups, tile providers, or
  improving map accessibility, performance, and UX.
---

# Leaflet Expert

Use this skill when the task involves Leaflet, React Leaflet, or product and UX
decisions tightly coupled to interactive web maps.

This skill is optimized for practical engineering work. It should help the
agent move from "make this map work" to a correct implementation that respects
library constraints, provider rules, accessibility, and map interaction
ergonomics.

## Official docs

- Leaflet API reference: https://leafletjs.com/reference.html
- Leaflet examples index: https://leafletjs.com/examples.html
- React Leaflet introduction: https://react-leaflet.js.org/docs/start-introduction/
- React Leaflet installation: https://react-leaflet.js.org/docs/start-installation/
- React Leaflet map API: https://react-leaflet.js.org/docs/api-map/
- React Leaflet components API:
  https://react-leaflet.js.org/docs/api-components/
- OSM tile usage policy: https://operations.osmfoundation.org/policies/tiles/

If version-specific behavior is uncertain, read the current official docs before
changing code. Do not guess about mutable props, SSR support, tile-provider
terms, or plugin compatibility.

## Goal

Deliver map work that is:

- correct for the actual stack: Leaflet only, React Leaflet, or framework-wrapped
- explicit about rendering model and data size tradeoffs
- accessible to keyboard and assistive-technology users
- respectful of attribution and tile-provider policy
- careful about popup safety, bounds, and user interaction ergonomics
- scalable enough for the dataset and UI complexity involved

## Core principles

Apply these principles throughout the task:

1. **Inspect the actual map stack first.** Determine whether the repo uses
   plain Leaflet, React Leaflet, custom wrappers, or a framework integration
   such as Next.js.
2. **Treat setup failures as first-class suspects.** Missing CSS, no container
   height, broken marker assets, SSR imports, and immutable prop assumptions are
   common root causes.
3. **Choose primitives by dataset size and interaction needs.** Use DOM markers
   for smaller, highly interactive point sets; prefer GeoJSON, CircleMarker, and
   Canvas-backed rendering for larger datasets.
4. **Do not hide legal attribution.** Tile-provider attribution is not optional.
5. **Preserve accessibility defaults unless the map is decorative.** Keyboard
   access and marker labeling matter. Decorative maps should be removed from the
   accessibility tree instead of left half-interactive.
6. **Do not put critical information only inside a popup.** Popups are useful,
   but they are not a substitute for accessible summaries, labels, or adjacent
   content.
7. **Treat popup HTML as unsafe by default.** Sanitize untrusted content before
   binding it.
8. **Prefer meaningful default bounds and viewports.** A map should open on the
   area or data users care about, not an arbitrary center and zoom.

## Inspect first

Before editing anything, identify:

- whether the project uses Leaflet directly or through React Leaflet
- the installed Leaflet and React Leaflet versions
- where Leaflet CSS is loaded
- whether the map container has an explicit height
- whether the app renders on the server and therefore needs client-only map
  loading
- which tile provider is in use and what attribution it requires
- approximate dataset size and geometry types: markers, GeoJSON points, lines,
  polygons, raster overlays, WMS, or non-geographic images
- whether the current code uses bounds fitting, layer groups, custom panes,
  geolocation, plugins, or custom marker icons
- whether marker icon assets are already configured correctly in the bundler
- whether map content is decorative, informative, or primary UI

Useful signals include `leaflet` or `react-leaflet` dependencies, imported CSS,
map wrapper components, `MapContainer`, `useMap`, `L.map`, `L.geoJSON`,
`fitBounds`, tile-layer URLs, and any references to marker clustering or custom
CRS.

## Workflow

Follow this workflow unless the user asks for one specific slice.

### 1. Classify the implementation

- **Plain Leaflet:** favor direct `L.map`, `L.tileLayer`, `L.geoJSON`,
  `L.control.layers`, and related APIs.
- **React Leaflet:** respect the wrapper's lifecycle and immutable-by-default
  behavior.
- **SSR framework:** assume client-only rendering until proven otherwise.

### 2. Fix the foundation first

Before deeper changes, confirm:

- Leaflet CSS is loaded
- the map container has a defined height
- the tile layer has visible attribution
- marker icons will resolve in the current asset pipeline
- server rendering will not import Leaflet on the server

If these are wrong, fix them before debugging interactions.

### 3. Pick the right map primitive

Use the smallest correct primitive for the job:

| Need | Prefer |
|---|---|
| A few clickable, labeled points | `Marker` |
| Hundreds or thousands of point features | `GeoJSON` + `pointToLayer` or `CircleMarker` |
| Shared operations on several layers | `LayerGroup` or `FeatureGroup` |
| Data-driven lines or polygons | `GeoJSON` with `style(feature)` |
| Toggleable basemaps and overlays | layers control |
| Labels above data but not intercepting clicks | custom pane with `pointer-events: none` |
| Bounds-driven map setup | `fitBounds` or `bounds` on initial render |
| Non-geographic images or floor plans | `CRS.Simple` |
| WMS or TMS-backed GIS sources | `tileLayer.wms` or TMS URL pattern |

### 4. Apply React Leaflet rules when relevant

These rules are non-negotiable in React Leaflet work:

1. `MapContainer` props are immutable after mount. Do not expect changing
   `center`, `zoom`, `bounds`, or similar props to update the live map.
2. To change the map after mount, use `useMap()`, `useMapEvent()`,
   `useMapEvents()`, or a ref-driven pattern from a child component.
3. Hooks can only run under a `MapContainer` descendant.
4. In TypeScript, import from `react-leaflet`, not sub-paths, so types resolve.
5. If the app uses SSR, load the map client-side only.
6. Keep `eventHandlers` objects stable with `useMemo` when re-renders matter.
7. When a Leaflet object is effectively not mutable through props, prefer
   remounting with a changed `key` over fighting the wrapper.

### 5. Choose interaction patterns deliberately

- Use popups for click-driven detail, not for every label.
- Use tooltips for lightweight labels and hover hints.
- Prefer `fitBounds` to show loaded data instead of guessing center and zoom.
- Consider disabling scroll-wheel zoom on embedded maps inside long pages.
- Use `maxBounds` only when constraining the view truly helps the task.
- When layering labels above shapes, use panes instead of brittle z-index hacks.

### 6. Present information clearly

- Make the data layer the star. Use a quiet basemap when overlays carry the main
  meaning.
- Show only the amount of information users can parse at the current zoom level.
  Cluster, summarize, or progressively reveal detail instead of dumping
  everything at once.
- Use clear visual hierarchy: stronger contrast for selected or primary data,
  weaker treatment for context.
- Provide legends, units, and labels whenever color, size, or symbol shape
  encodes meaning.
- Prefer persistent side panels, lists, or summary cards for important details;
  use popups as a complement, not the only information surface.
- Keep selection and hover states obvious and consistent across map and any
  linked UI outside the map.
- Handle empty, loading, and error states explicitly. A blank map with no
  explanation is not a valid UX.
- Adapt for mobile: larger touch targets, less hover dependence, and simpler
  overlays or controls.

### 7. Keep maps accessible

- Leave keyboard navigation enabled for interactive maps.
- Give every interactive marker a clear `alt` or `title`.
- Do not communicate important information only through color.
- For choropleths or dense thematic maps, provide an adjacent textual summary or
  table when the map carries important information.
- If the map is purely decorative, remove it from the interaction and
  accessibility tree rather than leaving it focusable.

### 8. Scale appropriately

Use this default decision guide:

- up to roughly 100 to 200 highly interactive points: `Marker`
- up to a few thousand points: `CircleMarker`, GeoJSON, and `preferCanvas`
- larger or denser point sets: clustering, heatmaps, or vector-tile-oriented
  plugins
- heavy viewport-driven fetches: prefer `moveend` over noisy `move` listeners

Do not render thousands of DOM markers unless the user explicitly accepts the
cost and the dataset is small enough in practice.

## Practical guidance

### Setup checklist

When creating or repairing a map, confirm all of the following:

1. Leaflet CSS is loaded.
2. The map container has an explicit height.
3. Attribution is present and visible.
4. The initial view is meaningful for the data.
5. React Leaflet maps are not imported during SSR.
6. Marker icon assets resolve in the current build pipeline.

### Common Leaflet moves

Use these APIs intentionally:

- `setView`, `fitBounds`, `flyTo`, `setMaxBounds`
- `locate`, `stopLocate`, `locationfound`, `locationerror`
- `geoJSON`, `style`, `pointToLayer`, `onEachFeature`, `filter`
- `layerGroup`, `featureGroup`, `control.layers`
- `createPane`, `getPane`
- `imageOverlay`, `videoOverlay`, `svgOverlay`
- `tileLayer.wms`

### React Leaflet patterns worth preferring

- `useMap()` for imperative map control
- `useMapEvents()` for location, click, and movement behavior
- `ref={setMap}` only when external state really needs the map instance
- `useMemo` for stable handler maps and expensive JSX subtrees
- a remount via `key` when the map must be rebuilt from scratch

### Security and safety rules

- Do not bind untrusted strings directly into popups.
- Do not remove attribution to "clean up" the UI.
- Do not disable keyboard or focus behavior on an interactive map without a
  documented accessible alternative.
- Do not assume free OSM tiles are appropriate for production traffic.

### UX review checklist

Before concluding map work, check:

1. Is the initial view meaningful for the task and dataset?
2. Is the main data visually distinct from the basemap?
3. Can users understand symbols, colors, and units without guessing?
4. Is important information available outside of transient popups?
5. Does the interaction still make sense on touch devices and keyboard-only use?
6. Does the rendering strategy match the dataset size?

## Common anti-patterns

Watch for and correct these:

- no CSS height on the map container
- broken default marker icons in bundlers
- changing `MapContainer` props and expecting a live update
- importing React Leaflet sub-paths in TypeScript
- server-rendering Leaflet components
- rendering too many DOM markers
- using popups as the only place users can discover critical information
- overloading the map with too many simultaneous labels or layers
- using a noisy basemap that competes with the actual data
- shipping a blank, loading, or empty map state with no explanation
- forgetting `pointer-events: none` on a label pane
- hiding attribution or moving it somewhere non-compliant
- using `CRS.Simple` while thinking coordinates are `[x, y]`

## Output expectations

When you use this skill, report:

- which map stack you found: Leaflet, React Leaflet, or both
- which docs or examples you relied on for the implementation
- the chosen rendering and interaction strategy
- any accessibility or tile-policy constraints that shaped the solution
- what files were added or changed
- any remaining plugin, provider, or deployment follow-up the user should know

## Example trigger phrases

- "Build an interactive Leaflet map for this page"
- "Fix this React Leaflet component"
- "Why is my map blank?"
- "How should I render thousands of points on this map?"
- "Add GeoJSON polygons with hover and popup behavior"
- "Make this map work in Next.js"
- "Improve the accessibility of this map"
- "Should this use markers, circle markers, or clustering?"

## Reference material

Bundled research notes live in:

- `references/research-notes.md`

Use them for the source inventory, official example coverage, UX guidance, and
pitfall reference this skill is built on.
