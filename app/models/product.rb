class Product < ApplicationRecord
    has_many :subscribers, dependent: :destroy
    has_one_attached :featured_image
    validates :name, presence: true
    validates :inventory_count, presence: true, numericality: { greater_than_or_equal_to: 0 }
end
