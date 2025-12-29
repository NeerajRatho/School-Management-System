class Api::V1::SchoolAdminsController < Api::V1::BaseController
  before_action :authorize_admin, except: [:update_assigned_school, :dashboard]
  before_action :set_school_admin, only: [:show, :update, :destroy]

  before_action :authorize_school_admin, only: [:update_assigned_school, :dashboard]

  def index
    render json: User.school_admin
  end

  def show
    render json: @school_admin
  end

  def create
    user = User.new(user_params.merge(role: :school_admin))

    if user.save
      render json: user, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    if @school_admin.update(user_params)
      render json: @school_admin
    else
      render json: { errors: @school_admin.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def dashboard
    school = @current_user.school

    render json: {
      school: {
        id: school.id,
        name: school.name,
        address: school.address
      },

      stats: {
        courses: school.courses.count,

        batches: school.courses
                       .joins(:batches)
                       .count,

        students: User.joins(enrollments: { batch: :course })
                      .where(courses: { school_id: school.id })
                      .where(enrollments: { status: "approved" })
                      .distinct
                      .count
      },

      enrollment_requests: Enrollment
        .joins(batch: :course)
        .where(courses: { school_id: school.id })
        .where(status: "pending")
        .includes(:user, batch: :course)
        .map do |e|
          {
            id: e.id,
            student_name: e.user.name,
            batch_name: e.batch.name,
            course_name: e.batch.course.name
          }
        end
    }
  end

  def update_assigned_school
    school = @current_user.school

    unless school
      return render json: { error: "No school assigned" }, status: :unprocessable_entity
    end

    if school.update(update_params)
      render json: school
    else
      render json: { errors: school.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @school_admin.destroy
    head :no_content
  end

  private

  def set_school_admin
    @school_admin = User.school_admin.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :password, :school_id)
  end

  def update_params
    params.require(:school).permit(:name, :address)
  end

  def authorize_school_admin
    unless @current_user.school_admin?
      render json: { error: "Forbidden" }, status: :forbidden
    end
  end

  def authorize_admin
    render json: { error: "Forbidden" }, status: 403 unless @current_user.admin?
  end
end
