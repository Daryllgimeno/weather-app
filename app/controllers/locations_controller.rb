class LocationsController < ApplicationController
  def index
    @locations = Location.all
    @location = Location.new
  end

  def create
    @location = Location.new(location_params)

    respond_to do |format|
    if @location.save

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
end
