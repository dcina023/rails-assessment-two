
class VendorsController < ApplicationController
  def index
    @vendors = Vendor.all
  end

  def show
  @vendor = Vendor.find(params[:id])
  @sweet_vendor = SweetVendor.new
  end

  def new
    @vendor = Vendor.new
  end

  def create
    @vendor = Vendor.new(vendor_params)
    if @vendor.save
      redirect_to @vendor, notice: "Vendor created!"
    else 
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @vendor = Vendor.find(params[:id])
  end

  def update
    @vendor = Vendor.find(params[:id])

    if @vendor.update(vendor_params)
      redirect_to @vendor, notice: "Vendor updated"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private 

  def vendor_params
    params.require(:vendor).permit(:name, sweet_ids: [])
  end
end
