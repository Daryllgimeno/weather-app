require "test_helper"
require "minitest/mock"

class LocationControllerTest < ActionDispatch::IntegrationTest
setup do
  @location = Location.create!(name: "Makati, Philippines", timezone: "Asia/Manila")
end

  test "should get index" do
    get locations_url
    assert_response :success

  end
end
