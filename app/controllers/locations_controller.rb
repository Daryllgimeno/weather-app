class LocationsController < ApplicationController
  def index
    @locations = Location.all
  end

  def create
    @location = Location.new(location_params)
    if @location.save
      redirect_to locations_path
    else
      flash[:danger] = @location.errors.full_messages.join(", ")
      redirect_to locations_path
    end
  end

  def destroy
    @location = Location.find(params[:id])
    @location.destroy
    redirect_to locations_path
  end

  private

  def location_params
    params.require(:location).permit(:name)
  end
end
