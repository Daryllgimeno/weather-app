require "test_helper"

class LocationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get locations_url
    assert_response :success
  end

  test "should create location" do
    assert_difference("Location.count", 1) do
      post locations_url, params: { location: { name: "Cebu, Philippines" } }
    end
    assert_redirected_to locations_path
  end

  test "should not create location with blank name" do
    assert_no_difference("Location.count") do
      post locations_url, params: { location: { name: "" } }
    end
    assert_response :redirect
  end

  test "should destroy location" do
    location = Location.create!(name: "Makati, Philippines")
    assert_difference("Location.count", -1) do
      delete location_url(location)
    end
    assert_redirected_to locations_path
  end
end
