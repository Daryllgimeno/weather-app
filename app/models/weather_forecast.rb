class WeatherForecast < ApplicationRecord
  belongs_to :location

  validates :date, presence: true
  validates :condition, presence: true
end
