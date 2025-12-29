class Api::V1::DashboardController < Api::V1::BaseController
  before_action :authorize_admin

  def stats
    render json: {
      total_schools: School.count,
      total_school_admins: User.school_admin.count,
      total_students: User.student.count,
      total_courses: Course.count
    }
  end

  private

  def authorize_admin
    render json: { error: "Forbidden" }, status: 403 unless @current_user.admin?
  end
end
