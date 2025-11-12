class LocationsController < ApplicationController

  def index
    @locations = Location.includes(:weather_records, :weather_forecasts).all

    @location = Location.new

    @locations.each do |loc|
      update_forecast_for(loc)
    end
  end

  def create
    @location = Location.new(location_params)

    respond_to do |format|
    if @location.save

      update_forecast_for(@location)

      format.turbo_stream
      format.html { redirect_to locations_path, notice: "Location added!" }

    else
      format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "new_location",
            partial: "locations/form",
            locals: { location: @location }
          )
        end
        format.html do
      flash[:danger] = @location.errors.full_messages.join(", ")
      redirect_to locations_path
    end
  end
end
end

  def destroy
    @location = Location.find(params[:id])
    @location.destroy

    respond_to do |format|
      format.turbo_stream
      format.html { redirect_to locations_path, notice: "Location deleted!" }
    end
  end

  private

  def location_params
    params.require(:location).permit(:name)
  end
def update_forecast_for(location)
  forecasts = WeatherService.five_day(location.name)
  return if forecasts.blank?

  location.weather_forecasts.destroy_all

  forecasts.each do |f|
    location.weather_forecasts.create!(
      date: f[:date],
      temp_min: f[:temp_min],
      temp_max: f[:temp_max],
      condition: f[:condition]
    )
  end
end

end
