class Course < ApplicationRecord
  self.table_name = "courses"
  belongs_to :school
  has_many :batches

  validates :name, presence: true, uniqueness: true
end
