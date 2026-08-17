class SweetVendorsController < ApplicationController
  def create
    @sweet_vendor = SweetVendor.new(sweet_vendor_params)

    if @sweet_vendor.save
      redirect_to vendor_path(@sweet_vendor.vendor), notice: "Sweet added to vendor!"
    else
      @vendor = Vendor.find(sweet_vendor_params[:vendor_id])
      render "vendors/show", status: :unprocessable_entity
    end
  end

  private

  def sweet_vendor_params
    params.require(:sweet_vendor).permit(:vendor_id, :sweet_id, :comment)
  end
end