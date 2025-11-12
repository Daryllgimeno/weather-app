class CreateWeatherForecasts < ActiveRecord::Migration[8.1]
  def change
    create_table :weather_forecasts do |t|
      t.references :location, null: false, foreign_key: true
      t.date :date
      t.float :temp_min
      t.float :temp_max
      t.string :condition

      t.timestamps
    end
  end
end
