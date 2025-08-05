require_relative "../views/orders_view"

class OrdersController
  def initialize(meal_repository, customer_repository, employee_repository, order_repository)
    @meal_repository = meal_repository
    @customer_repository = customer_repository
    @employee_repository = employee_repository
    @order_repository = order_repository
    @orders_view = OrdersView.new
    @meals_view = MealsView.new
    @customers_view = CustomersView.new
  end

  def add
    # Perguntando o meal
    meals = @meal_repository.all
    @meals_view.display(meals)
    index = @meals_view.ask_index
    meal = meals[index]

    # Perguntando o customer
    customers = @customer_repository.all
    @customers_view.display(customers)
    index = @customers_view.ask_index
    customer = customers[index]

    # Perguntar o rider
    riders = @employee_repository.all_riders
    @orders_view.display_riders(riders)
    index = @orders_view.ask_rider_index
    employee = riders[index]

    order = Order.new(meal:, customer:, employee:)

    @order_repository.create(order)
  end

  def list_undelivered_orders
    undelivered_orders = @order_repository.undelivered_orders
    @orders_view.display(undelivered_orders)
  end

  def list_my_orders(employee)
    my_orders = @order_repository.undelivered_orders.select { |order| order.employee == employee }
    @orders_view.display(my_orders)
  end

  def mark_as_delivered(employee)
    my_orders = @order_repository.undelivered_orders.select { |order| order.employee == employee }
    @orders_view.display(my_orders)
    index = @orders_view.ask_index
    order = my_orders[index]

    @order_repository.mark(order)
  end
end
