require_relative "../views/sessions_view"

class SessionsController
  def initialize(employee_repository)
    @employee_repository = employee_repository
    @view = SessionsView.new
  end

  def login
    # 1. Perguntar o username
    username = @view.ask_username
    # 2. Perguntar o password
    password = @view.ask_password
    # 3. Encontrar o employee pelo username
    employee = @employee_repository.find_by_username(username)
    # 4. Verificar se o employee existe e se o password está correto
    if employee && employee.password == password
      # 5. Se sim, mostrar uma mensagem de sucesso
      @view.login_success(employee)
    else
      # 6. Se não, mostrar uma mensagem de erro
      @view.login_failure
      # 7. Voltar para o passo 1 (login)
      login
    end
    # 8. Retornar o employee autenticado
    employee
  end
end
