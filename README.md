# 🌤 Weather App
![alt text](image.png)

## 🛠️ Installation

```bash
git clone https://github.com/yourusername/weather-app.git
cd weather-app
bundle install
yarn install

for weather api, i used openweather https://openweathermap.org/ 
make it sure to put it in .env for safety purpose


rails db:create
rails db:migrate
rails db:seed   # adds preset locations: New York, London, Paris
rails server
