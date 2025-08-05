class OrdersView

  def display_riders(employees)
    puts "Available Riders:"
    employees.each_with_index do |employee, index|
      puts "#{index + 1} - #{employee.username}"
    end
  end

  def ask_rider_index
    puts "Select a rider by index:"
    gets.chomp.to_i - 1
  end

  def ask_index
    puts "Select an index:"
    gets.chomp.to_i - 1
  end

  def display(orders)
    orders.each_with_index do |order, index|
      puts "#{index + 1} - Meal: #{order.meal.name}, Customer: #{order.customer.name}, Rider: #{order.employee.username}"
    end
  end
end
