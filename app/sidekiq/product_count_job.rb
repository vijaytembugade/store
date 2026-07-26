class ProductCountJob
  include Sidekiq::Job

  def perform
    count = Product.count
    Sidekiq.redis do |conn|
      conn.set("product_count", count)
      conn.set("product_count_updated_at", Time.current.to_s)
    end
    Rails.logger.info "Product count: #{count}"
  end
end
