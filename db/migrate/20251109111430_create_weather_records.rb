class CreateWeatherRecords < ActiveRecord::Migration[8.1]
  def change
    create_table :weather_records do |t|
      t.references :location, null: false, foreign_key: true
      t.float :temperature
      t.string :condition

      t.timestamps
    end
  end
end
