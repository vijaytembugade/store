class SupplierAccount < ApplicationRecord
    has_one :suppliers, dependent: :destroy
end
