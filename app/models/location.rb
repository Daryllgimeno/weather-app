require 'timezone'

class Location < ApplicationRecord
  
    validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }


    has_many :weather_records, dependent: :destroy
    has_many :weather_forecasts, dependent: :destroy
    before_save :downcase_name

  before_create :set_timezone
  after_create :save_weather





def current_weather
  WeatherService.fetch(name)
  
end



def save_weather
  res = current_weather
  return unless res

  temp        = res.dig("main", "temp")
  temp_min    = res.dig("main", "temp_min")
  temp_max    = res.dig("main", "temp_max")
  humidity    = res.dig("main", "humidity")
  pressure    = res.dig("main", "pressure")
  condition   = res.dig("weather", 0, "description")
  wind_speed  = res.dig("wind", "speed")
  wind_deg    = res.dig("wind", "deg")
  visibility  = res["visibility"]
  clouds      = res.dig("clouds", "all")


  return unless temp && condition

  weather_records.create(
    temperature: temp,
    condition: condition,
    humidity: humidity,
    pressure: pressure,
    wind_speed: wind_speed,
    wind_deg: wind_deg,
    temp_min: temp_min,
    temp_max: temp_max,
    visibility: visibility,
    cloudiness: clouds
  )
end


    private

    def downcase_name
        name.downcase!
    end

 




    def set_timezone

        res = WeatherService.fetch(name)


    if res["coord"].present?
    begin
        self.timezone = Timezone.lookup(res["coord"]["lat"], res["coord"]["lon"]).name
    rescue Timezone::Error::Base => e
        Rails.logger.error("Timezone Error: #{e.message}")
    end
    else
    Rails.logger.warn("Weather data not found for #{name}")
    end
    end
end
