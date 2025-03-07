class JournalEntriesController < ApplicationController
  def index
    year = params[:year].to_i
    month = params[:month].to_i

    start_date = Date.new(year, month, 1)
    end_date = start_date.end_of_month

    orders = Order.where(ordered_at: start_date..end_date)

    # Debugging prints
    puts "Fetched Orders: #{orders.to_a}"
    orders.each do |order|
      puts "Order ID: #{order.id}, Price: #{order.price_per_item}, Quantity: #{order.quantity}, Shipping: #{order.shipping}, Tax Rate: #{order.tax_rate}, Payment Amount: #{order.payment_amount}"
    end

    # Calculations
    total_sales = orders.sum { |o| o.price_per_item.to_f * (o.quantity || 0).to_i }
    total_shipping = orders.sum { |o| o.shipping.to_f }
    average_tax_rate = orders.average(:tax_rate) || 0
    total_taxes = total_sales * average_tax_rate.to_f
    total_payments = orders.sum { |o| o.payment_amount.to_f }

    # Journal Entry with Fixed "Accounts Receivable"
    journal_entry = [
      { account: "Accounts Receivable", debit: total_sales + total_shipping + total_taxes, credit: total_payments },
      { account: "Revenue", debit: 0, credit: total_sales },
      { account: "Shipping Revenue", debit: 0, credit: total_shipping },
      { account: "Sales Tax Payable", debit: 0, credit: total_taxes },
      { account: "Cash", debit: total_payments, credit: 0 }
    ]

    render json: { journal_entry: journal_entry }
  end
end
