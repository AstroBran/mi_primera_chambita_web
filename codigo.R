if (!require(pacman)) install.packages("pacman")
pacman::p_load(readxl, sf, leaflet)
lat <- c(6.245368, 6.264823, 6.273265, 6.340576, 6.269874, 6.219133, 6.250025, 6.290751, 6.335011, 6.331314)
lon <- c(-75.551109, -75.569444, -75.588756, -75.535545, -75.564352, -75.588231, -75.549929, -75.562965, 
         -75.548097, -75.568598)
place <- c("ITM Fraternidad", "Universidad de Antioquia", "ITM Robledo", "UVA aguas claras"
, "Jardin Botanico", "Aeropuerto Olaya Herrero", "Parroquia el Niño Jesús de Praga", "Palermo", "Polideportivo Tulio Ospina", 
"Universidad de San Buenaventura")
df <- data.frame(lat, lon, place)
points <- st_as_sf(df, coords = c("lon", "lat"), crs = 4326)
leaflet(points) %>% 
  addTiles() %>% 
  addMarkers(popup = ~place) %>% 
  addControl("<h1>Mi primer mapa 🗺️</h1>", position = "topright")