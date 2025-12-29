class Api::V1::StudentsController < Api::V1::BaseController
  before_action :authorize_admin
  
  def dashboard
  end
end