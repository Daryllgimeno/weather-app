require 'timezone'

class Location < ApplicationRecord
     validates :name, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }


    has_many :weather_records, dependent: :destroy

    before_save :downcase_name

  before_create :set_timezone
  after_create :save_weather





def current_weather
  WeatherService.fetch(name)
end





   def save_weather
        res = current_weather
        temp = res.dig("main", "temp")
        condition = res.dig("weather", 0, "description")
        return unless temp && condition

        weather_records.create(temperature: temp, condition: condition)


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
