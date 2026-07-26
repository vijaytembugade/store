class CreateSupplierAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :supplier_accounts do |t|
      t.integer :account_number

      t.timestamps
    end
  end
end
