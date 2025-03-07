require 'csv'

namespace :import do
  desc "Import orders and payments from CSV"
  task orders: :environment do
    filepath = Rails.root.join('data/orders.csv')  

    CSV.foreach(filepath, headers: true) do |row|
      order = Order.create!(
        ordered_at: row['ordered_at'],
        price_per_item: row['price_per_item'].to_f,
        quantity: row['quantity'].to_i,
        shipping: row['shipping'].to_f,
        tax_rate: row['tax_rate'].to_f
      )

      Payment.create!(
        order: order,
        payment_amount: row['payment_amount'].to_f,
        payment_date: row['payment_date']
      )
    end

    puts "CSV import completed!"
  end
end
