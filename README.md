# Explore Riyadh

Twelve places to see in Riyadh, with photos, a map, a day planner and a film.

Made with React, JavaScript, OpenStreetMap.

## Run it on localhost

Double-click `START.bat`. Your browser opens http://localhost:8004.
Keep the black window open while you use the app, and close it to stop.

There is nothing to install: the server is a small Windows PowerShell script (`server.ps1`).

## Change the look

The colours are in the list at the top of `css/theme.css`. Save the file and refresh the page.

## How it works

Twelve places to see in Riyadh, with 24 photos. Click a photo or a picture on the map, choose a kind of place, or put up to six places in "My day".

- **My day** tries every order of the chosen places and keeps the shortest, measured in a straight line. The button opens that route in Google Maps, which needs the internet.
- **The photos** come from Wikimedia Commons, with the photographer in the corner.
- **The film** at the end is not a video file. The browser draws it from the photos: the camera flies into an opening in every photo, such as the gap in Kingdom Centre, and comes out at the next place. The outlines of the openings are at the top of `js/film.js`. If you change one of those photos, draw its outline again.
- **The map** shows the main roads from OpenStreetMap. Places that are close together are pushed apart, and a thin line points to the real spot.
- **What it leaves out:** opening times and prices, because they change. The best times and how long to stay are advice, not facts. Check the texts now and then: places close, and Riyadh Season has new dates every year.
- The page was built together with an AI assistant.

## Licences

- **Map:** © OpenStreetMap contributors, Open Database License. See `js/LICENCE-map.txt`. Keep the line on the map.
- **Photos:** Creative Commons, see `img/riyadh/LICENCE-photos.txt`. Keep the names of the photographers.
- **React** (MIT) and **htm** (Apache 2.0): see `js/react/`. **Fonts** (SIL Open Font License): see `fonts/`.
