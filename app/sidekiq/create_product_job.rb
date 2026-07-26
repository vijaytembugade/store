class CreateProductJob
  include Sidekiq::Job

  def perform(params)
    Product.create!(
      name: params["name"],
      details: params["details"],
      inventory_count: params["inventory_count"]
    )
  end
end
