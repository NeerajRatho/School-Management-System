class Api::V1::BatchesController < Api::V1::BaseController
  before_action :authorize_school_admin, except: [:get_batches, :enrollments, :classmates]
  before_action :set_course, except: [:show, :get_batches, :enrollments, :classmates]
  before_action :set_batch, only: [:show, :update, :destroy]

  def index
    render json: @course.batches
  end

  def get_batches
    batches = Batch.where(course_id: params[:id])
    render json: batches 
  end

  def enrollments
    batch = Batch.find(params[:id])

    enrollments = batch.enrollments.includes(:user)

    render json: enrollments.map { |e|
      {
        id: e.id,
        status: e.status,
        student_name: e.user.name,
        student_email: e.user.email
      }
    }
  end

  def show
    @batch = Batch.find(params[:id])
    render json: @batch
  end

  def create
    batch = @course.batches.new(batch_params)

    if batch.save
      render json: batch, status: :created
    else
      render json: { errors: batch.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @batch.update(batch_params)
      render json: @batch
    else
      render json: { errors: @batch.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @batch.destroy
    head :no_content
  end

  def classmates
    batch = Batch.find(params[:batch_id])

    classmates = batch.enrollments
                      .includes(:user)
                      .where.not(user_id: @current_user.id)

    render json: classmates.map { |e|
      {
        student_name: e.user.name,
        student_name: e.user.email
      }
    }
  end

  private

  def authorize_school_admin
    render json: { error: "Forbidden" }, status: :forbidden unless @current_user.school_admin?
  end

  def set_course
    course_id = params.dig(:batch, :course_id) || params[:course_id]

    @course = Course
      .joins(:school)
      .where(schools: { id: @current_user.school_id })
      .find(course_id)
  end

  def set_batch
    @batch = Batch.find(params[:id])
  end

  def batch_params
    params.require(:batch).permit(:name, :course_id)
  end
end
