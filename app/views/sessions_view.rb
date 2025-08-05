class SessionsView
  def ask_username
    puts "Username?"
    gets.chomp
  end

  def ask_password
    puts "Password?"
    gets.chomp
  end

  def login_success(employee)
    puts "Welcome, #{employee.username}!"
  end

  def login_failure
    puts "Invalid username or password. Please try again."
  end
end
