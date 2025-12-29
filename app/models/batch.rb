class Batch < ApplicationRecord
  self.table_name = "batches"

  belongs_to :course
  has_many :enrollments
  has_many :users, through: :enrollments

  validates :name, presence: true,
                   uniqueness: { scope: :course_id,
                                 message: "already exists for this course" }
end
