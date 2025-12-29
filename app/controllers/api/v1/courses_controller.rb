class Api::V1::CoursesController < Api::V1::BaseController
  before_action :authorize_school_admin, except: [:get_courses]
  before_action :set_school, except: [:get_courses]
  before_action :set_course, only: [:update, :destroy]

  def index
    render json: @school.courses
  end

  def get_courses
    courses = Course.where(school_id: params[:id])
    render json: courses 
  end

  def show
    course = @current_user.school.courses.find(params[:id])
    render json: course
  end

  def create
    course = @school.courses.new(course_params)

    if course.save
      render json: course, status: :created
    else
      render json: { errors: course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @course.update(course_params)
      render json: @course
    else
      render json: { errors: @course.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    head :no_content
  end

  private

  def authorize_school_admin
    render json: { error: "Forbidden" }, status: :forbidden unless @current_user.school_admin?
  end

  def set_school
    @school = @current_user.school
  end

  def set_course
    @course = @school.courses.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name)
  end
end
