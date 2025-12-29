class Api::V1::UsersController < Api::V1::BaseController
  def get_user
    render json: { id: @current_user.id, name: @current_user.name, role: @current_user.role }
  end
end
