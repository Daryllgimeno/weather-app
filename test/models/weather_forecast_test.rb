require "test_helper"
require "minitest/mock"

class WeatherForecastTest < ActiveSupport::TestCase
  setup do
    @location = Location.create(name: "Santa Maria, Bulacan")
    @forecast = WeatherForecast.new(
      location: @location,
      date: Date.today,
      temp_min: 20,
      temp_max: 30,
      condition: "Clear"
    )
  end

  test "should be valid with all attributes" do
    assert @forecast.valid?
  end

  test "should belong to a location" do
    assert_respond_to @forecast, :location
    assert_equal @location, @forecast.location
  end

  test "should not be valid without a date" do
    @forecast.date = nil
    assert_not @forecast.valid?
  end

  test "should not be valid without a condition" do
    @forecast.condition = nil
    assert_not @forecast.valid?
  end
end
