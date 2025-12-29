module JsonWebToken
  SECRET_KEY = Rails.application.secret_key_base

  def encode(payload)
    JWT.encode(payload, SECRET_KEY)
  end

  def decode(token)
    JWT.decode(token, SECRET_KEY)[0]
  end
end