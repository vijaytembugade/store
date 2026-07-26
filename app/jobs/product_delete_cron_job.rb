class ProductDeleteCronJob < ApplicationJob
    queue_as :cron

    def perform
      Product.where("created_at < ?", 30.minutes.ago).destroy_all
    end
end
