class Api::V1::BaseController < ActionController::API
  include JsonWebToken

  before_action :authenticate

  def authenticate
    header = request.headers['Authorization']
    return render json: { error: 'Unauthorized' }, status: 401 unless header

    decoded = decode(header.split(' ').last)
    @current_user = User.find(decoded['user_id'])
  rescue
    render json: { error: 'Unauthorized' }, status: 401
  end
end