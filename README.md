#  Weather App (Flutter + GetX + Location + API)

A Flutter Weather Application that fetches real-time weather data using **Latitude & Longitude**, device location, and OpenWeather API.

The app automatically detects the user's current location using GPS and shows temperature and area name.

---

##  Features

*  Get current location using GPS
*  Fetch weather using Latitude & Longitude
*  Convert Lat Long → Address
*  API call using NetworkCaller
*  State management using GetX
*  Reverse geocoding using Geocoding
*  Weather API integration

---

##  Screenshots

### Home Screen

![home](images/weather.png)


---

##  Packages Used

* geolocator
* geocoding
* get
* http

---


##  Location Logic

```
Service ON → Permission → Get Lat Lon → API → Address → UI
```

---

##  Weather API

Used OpenWeather API

```
https://api.openweathermap.org
```

---


## 👨‍💻 Author

Abdul Aziz Patwary

Flutter Developer
