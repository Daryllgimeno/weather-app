require "net/http"
require "json"

class WeatherRecord < ApplicationRecord
  validates :temperature, :condition, presence: true
  belongs_to :location
end
