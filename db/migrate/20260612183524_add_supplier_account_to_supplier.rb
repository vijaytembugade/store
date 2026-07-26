class AddSupplierAccountToSupplier < ActiveRecord::Migration[8.1]
  def change
    add_reference :suppliers, :supplier_account, null: false, foreign_key: true
  end
end
