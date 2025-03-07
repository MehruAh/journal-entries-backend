class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.datetime :ordered_at
      t.decimal :price_per_item
      t.integer :quantity
      t.decimal :shipping
      t.decimal :tax_rate
      t.decimal :payment_amount

      t.timestamps
    end
  end
end
