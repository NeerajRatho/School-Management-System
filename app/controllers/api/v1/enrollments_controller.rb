class Api::V1::EnrollmentsController < Api::V1::BaseController
  def index
    enrollments = @current_user.enrollments
      .includes(batch: { course: :school })

    render json: enrollments.map { |e|
      {
        enrollment_id: e.id,
        school: e.batch.course.school.name,
        course: e.batch.course.name,
        batch: e.batch.name,
        status: e.status
      }
    }
  end

  def create
    enrollment = Enrollment.new(
      user: @current_user,
      batch_id: params[:batch_id],
      status: 'pending'
    )

    if enrollment.save
      render json: enrollment, status: :created
    else
      render json: { error: enrollment.errors.full_messages.first },
             status: :unprocessable_entity
    end
  end

  def approve
    enrollment = Enrollment.find(params[:id])
    enrollment.update!(status: 'approved')
    render json: enrollment
  end


  def reject
    enrollment = Enrollment.find(params[:id])
    enrollment.update!(status: 'rejected')
    render json: enrollment
  end
end