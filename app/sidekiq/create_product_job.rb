class CreateProductJob
  include Sidekiq::Job

  def perform(name:, details: nil)
    # Do something
    Product.create!(name: name, details: details)
  end
end
