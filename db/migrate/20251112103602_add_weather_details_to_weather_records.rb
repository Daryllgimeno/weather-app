class AddWeatherDetailsToWeatherRecords < ActiveRecord::Migration[8.1]
  def change
    add_column :weather_records, :humidity, :float
    add_column :weather_records, :pressure, :float
    add_column :weather_records, :wind_speed, :float
    add_column :weather_records, :wind_deg, :integer
    add_column :weather_records, :temp_min, :float
    add_column :weather_records, :temp_max, :float
    add_column :weather_records, :visibility, :integer
    add_column :weather_records, :cloudiness, :integer
  end
end
