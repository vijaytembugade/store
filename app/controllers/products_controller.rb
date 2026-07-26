class ProductsController < ApplicationController
  def index
    @products = Product.all
  end

  def show
    @product = Product.find(params[:id])
  end

  def new
    @product = Product.new
  end

  def create
    CreateProductJob.perform(**product_params.to_h.symbolize_keys)
    redirect_to products_path, notice: "Product creation has been queued."
    # if product_params[:by_queue] == "true"
    #   ProductCreationJob.perform_later(**product_params.to_h.symbolize_keys)
    #   redirect_to products_path, notice: "Product creation has been queued."
    # else
    #   @product = Product.new(product_params)
    #   if @product.save
    #     redirect_to @product
    #   else
    #     render :new, status: :unprocessable_entity
    #   end
    # end
  end

  def destroy
    @product = Product.find(params[:id])
    @product.destroy
    redirect_to products_path
  end

  private

  def product_params
    params.expect(product: [ :name, :details, :featured_image, :by_queue, :inventory_count ])
  end
end
