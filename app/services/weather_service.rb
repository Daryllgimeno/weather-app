require "faraday"
require "json"

class WeatherService
  def self.fetch(location)
    return nil if location.blank?
    conn = Faraday.new(url: ENV["basedURL"])
    response = conn.get("/data/2.5/weather", {
      q: location,
      appid: ENV["apikey"],
      units: "metric"
    })

    if response.success?
      JSON.parse(response.body)
    else
      { error: "Error in fecthing of data" }
    end
  end


  def self.five_day(location)
  return [] if location.blank?

  conn = Faraday.new(url: ENV["basedURL"])
  response = conn.get("/data/2.5/forecast", {
    q: location,
    appid: ENV["apikey"],
    units: "metric"
  })

  return [] unless response.success?

  data = JSON.parse(response.body)
  daily_forecasts = data["list"].select.with_index { |_, i| i % 8 == 0 }

  daily_forecasts.first(5).map do |f|
    {
      date: Date.parse(f["dt_txt"]),
      temp_min: f["main"]["temp_min"],
      temp_max: f["main"]["temp_max"],
      condition: f["weather"][0]["main"]
    }
  end
rescue
  []   
end


end
