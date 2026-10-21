# 🌦️ Weather App

Application mobile Flutter permettant de visualiser la météo en temps réel de **5 villes internationales** : Berlin, Milan, Tokyo, Moscou et Dakar.

---

## 👥 Membres de l'équipe

| Nom                          | Rôle        |
|------------------------------|-------------|
| **Papa Ibrahima SAMB**       | Développeur |
| **Sidi Ahmed Tidjane SARR**  | Développeur |

---

## 📱 Fonctionnalités

- **Écran d'accueil** — Page de bienvenue avec un arrière-plan immersif et un bouton pour lancer le chargement.
- **Écran de progression** — Barre de chargement animée avec des messages rotatifs pendant le téléchargement des données météo.
- **Écran météo** — Liste scrollable des cartes météo pour chaque ville, affichant :
  - Le nom de la ville
  - La description du temps (ex. : *clear sky*, *light rain*, *thunderstorm*…)
  - La température en °C
  - Une icône météo dynamique (via `qweather_icons`)
  - Un arrière-plan contextuel adapté à la condition météo
- **Bouton de rechargement** — Permet de relancer la récupération des données à tout moment.

---

## 🏗️ Architecture du projet

Le projet suit une architecture **MVC** (Model-View-Controller) avec **GetX** comme gestionnaire d'état et de navigation.

```
lib/
├── main.dart                        # Point d'entrée de l'application
├── components/
│   ├── loading_bar.dart             # Barre de progression animée
│   └── reload_button.dart           # Bouton de rechargement
├── controllers/
│   └── weatherController.dart       # Logique métier et gestion d'état (GetX)
├── models/
│   ├── weather.dart                 # Modèles de données (Weather, Main, WeatherDescription)
│   └── weather.g.dart               # Code généré (json_serializable)
├── screens/
│   ├── home_screen.dart             # Écran d'accueil
│   ├── progress_screen.dart         # Écran de chargement / affichage météo
│   └── meteo_screen.dart            # Liste des cartes météo
├── service/
│   ├── weather_service.dart         # Client API REST (Retrofit + Dio)
│   └── weather_service.g.dart       # Code généré (retrofit_generator)
└── utils/
    └── constants.dart               # Chemins des images et constantes
```

---

## 🔧 Technologies et dépendances

| Technologie                  | Utilisation                                      |
|------------------------------|--------------------------------------------------|
| **Flutter** (SDK ≥ 3.12.0)  | Framework UI multiplateforme                     |
| **GetX**                     | Gestion d'état, injection de dépendances, navigation |
| **Dio**                      | Client HTTP                                      |
| **Retrofit**                 | Génération automatique du client API REST        |
| **json_annotation / json_serializable** | Sérialisation / désérialisation JSON   |
| **qweather_icons**           | Icônes météo                                     |

---

## 🌐 API utilisée

L'application consomme l'API [OpenWeatherMap](https://openweathermap.org/api) :

- **Endpoint** : `https://api.openweathermap.org/data/2.5/weather`
- **Paramètres** :
  - `q` — nom de la ville
  - `units=metric` — températures en Celsius
  - `appid` — clé API

---

## 🚀 Installation et lancement

### Prérequis

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (≥ 3.12.0)
- Un émulateur Android/iOS ou un appareil physique connecté

### Étapes

1. **Cloner le dépôt**
   ```bash
   git clone <url-du-repo>
   cd weather_app
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Générer le code (Retrofit & JSON Serializable)**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Lancer l'application**
   ```bash
   flutter run
   ```

---

## 📂 Assets

L'application utilise des images d'arrière-plan personnalisées :

- **Écrans** (`asset/images/screen_Images/`) — Fonds d'écran pour l'accueil et la page météo
- **Cartes météo** (`asset/images/card_Images/`) — Images contextuelles selon la condition météo :
  - ☀️ `clear_sky.png`
  - 🌤️ `partly_cloudy.png`
  - ⛅ `mostly_cloudy.png`, `scattered_clouds.png`, `broken_cloud.png`, `many_clouds.png`
  - 🌧️ `rainy_day.png`, `shower_rain.png`
  - ⛈️ `thunderstorm.png`
  - 🌫️ `mist.png`

---

## 📝 Licence

Projet réalisé dans le cadre de la **Licence 3 — DAR** (Développement d'Applications Réparties).
