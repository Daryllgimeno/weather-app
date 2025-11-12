class RemoveTimezoneFromLocations < ActiveRecord::Migration[7.0]
  def change
    remove_column :locations, :timezone, :string
  end
end
