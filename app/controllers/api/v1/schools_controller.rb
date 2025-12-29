class Api::V1::SchoolsController < Api::V1::BaseController
  before_action :authorize_admin, except: [:index]

  def index
    render json: School.all
  end

  def show
    school = School.find(params[:id])
    render json: school
  end

  def create
    school = School.new(school_params)
    if school.save
      render json: school, status: :created
    else
      render json: school.errors, status: 422
    end
  end

  def update
    school = School.find(params[:id])
    school.update!(school_params)
    render json: school
  end

  def destroy
    School.find(params[:id]).destroy
    head :no_content
  end

  private

  def school_params
    params.require(:school).permit(:name, :address)
  end

  def authorize_admin
    render json: { error: "Forbidden" }, status: 403 unless @current_user.admin?
  end
end
