class Enrollment < ApplicationRecord
  self.table_name = "enrollments"
  belongs_to :user
  belongs_to :batch

  validates :batch_id, uniqueness: {
    scope: :user_id,
    message: "already enrolled in this batch"
  }, on: :create

  enum :status, { pending: 0, approved: 1, rejected: 2 }
end
