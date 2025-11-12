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
end
