class User < ApplicationRecord
  has_secure_password

  belongs_to :school, optional: true
  has_many :enrollments
  has_many :batches, through: :enrollments

  enum :role, {
    admin: 0,
    school_admin: 1,
    student: 2
  }

  validates :name, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true
  validates :school_id, presence: true, if: :school_admin?
end
