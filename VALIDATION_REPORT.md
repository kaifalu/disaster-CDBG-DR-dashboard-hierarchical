# Static GitHub Pages validation report

Validation date: 8 August 2026

## Package checks completed

- Required root files and folders were present.
- `node --check assets/app.js` passed.
- `python -m py_compile scripts/build_static_data.py` passed.
- The static builder reproduced 128,382 finance rows in seven JavaScript chunks.
- Twenty-four year-partitioned narrative chunks were generated.
- State, county, and urban-area JavaScript geography assets were generated.
- Every deployable file is under 5 MB; the extracted static site is about 63 MB.
- Relative file paths were retained for both account-level and project-level
  GitHub Pages URLs.

## Browser smoke test completed

The site was served through a local HTTP server and opened in Chromium using a
1920 × 1080 viewport.

Observed results:

- HTTP status: 200.
- Two comparison panels rendered.
- Seven dataset summary badges rendered.
- Four Plotly containers rendered: two maps/fallbacks and two timelines.
- Initial loading screen dismissed correctly.
- Plot loading overlays dismissed correctly.
- Initial record KPI: 128,382.
- Selecting the first Year option changed the record KPI to 2,045.
- Selecting a Grantee enabled Project and produced 52 Project choices in the
  tested branch.
- Opening Panel 1 narratives produced 40 recent records.
- Panel 1 aggregate CSV generated successfully (365,591 bytes in the test).
- No JavaScript page errors or console errors were recorded.
- A second test served the dashboard below `/disaster_dashboard_github_pages/`,
  simulating a GitHub project-site subpath. It returned HTTP 200, rendered both
  panels, showed the 128,382-record KPI, and produced no page errors.

## WebGL qualification

The automated headless environment did not expose a WebGL context. The
application therefore displayed its intentional WebGL fallback message instead
of a blank or broken map. This validates graceful degradation. The map traces
use local GeoJSON/coordinate data and Plotly `choroplethmap`/`scattermap` with a
white background, so they do not depend on an external basemap token. A current
hardware-accelerated browser is required for the interactive map.

## Static-hosting qualification

The site was tested without Python application code, a database, API calls, or
server-side routes. All application dependencies required at runtime are
included inside the deployment folder. The only remaining action required for a
public URL is uploading/pushing the package to a repository and enabling Pages
for `main` and `/(root)`.
