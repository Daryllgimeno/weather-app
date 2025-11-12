require "test_helper"
require "minitest/mock"

class WeatherRecordTest < ActiveSupport::TestCase
  setup do
    @location = Location.create(name: "Santa Maria, Bulacan")
    @weather_record = WeatherRecord.new(
      location: @location,
      temperature: 25,
      condition: "clear"
    )
  end

  test "should be valid with temperature and condition" do
    assert @weather_record.valid?
  end

  test "should not be valid without temperature" do
    @weather_record.temperature = nil
    assert_not @weather_record.valid?
  end

  test "should not be valid without condition" do
    @weather_record.condition = nil
    assert_not @weather_record.valid?
  end

  test "should belong to a location" do
    assert_equal @location, @weather_record.location
  end
end
