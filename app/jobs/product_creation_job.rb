class ProductCreationJob < ApplicationJob
  queue_as :default

  def perform(name:, details: nil)
    Product.create!(name: name, details: details)
  end
end
