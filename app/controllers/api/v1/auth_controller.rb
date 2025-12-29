class Api::V1::AuthController < ActionController::API
  include JsonWebToken

   def signup
    role = params[:role]

    unless %w[student school_admin].include?(role)
      return render json: { error: 'Invalid role' }, status: 422
    end

    user = User.new(
      name: params[:name],
      email: params[:email],
      password: params[:password],
      role: role
    )

    if user.save
      token = encode(user_id: user.id)
      render json: {
        token: token,
        role: user.role,
        message: 'Signup successful'
      }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: 422
    end
  end

  def login
    user = User.find_by(email: params[:email])

    if user&.authenticate(params[:password])
      token = encode(user_id: user.id)
      render json: { token: token, role: user.role }
    else
      render json: { error: 'Invalid credentials' }, status: 401
    end
  end

  private

  def user_params
    params.permit(:name, :email, :password, :role)
  end
end
