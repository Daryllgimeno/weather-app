require "test_helper"
require "minitest/mock"

class LocationTest < ActiveSupport::TestCase
  setup do
    @valid_name = "Santa Maria, Bulacan"
    @location = Location.new(name: @valid_name)
  end


  
  test "should be valid with a name" do
    assert @location.valid?
  end

  test "should not be valid without a name" do
    @location.name = ""
    assert_not @location.valid?
  end

 test "should not allow duplicate names (case insensitive)" do
  original = Location.create!(name: @valid_name)
  duplicate = Location.new(name: @valid_name.upcase)
  assert_not duplicate.valid?
end

  test "should not allow names longer than 50 characters" do
    @location.name = "a" * 51
    assert_not @location.valid?
  end


  test "should have many weather_records" do
    assert_respond_to @location, :weather_records
  end

  test "should have many weather_forecasts" do
    assert_respond_to @location, :weather_forecasts
  end


  test "should downcase name before save" do
    loc = Location.create(name: "CEBU")
    assert_equal "cebu", loc.name
  end




  test "should create a weather_record after create" do
    fake_response = {
      "main" => { "temp" => 30, "temp_min" => 28, "temp_max" => 32, "humidity" => 70, "pressure" => 1012 },
      "weather" => [ { "description" => "clear" } ],
      "wind" => { "speed" => 5, "deg" => 180 },
      "visibility" => 10000,
      "clouds" => { "all" => 10 }
    }

    WeatherService.stub :fetch, fake_response do
      loc = Location.create(name: "Quezon City")
      record = loc.weather_records.last

      assert_not_nil record
      assert_equal 30, record.temperature
      assert_equal "clear", record.condition
    end
  end



end
