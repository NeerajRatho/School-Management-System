class School < ApplicationRecord
  self.table_name = "schools"
  has_many :courses
  has_many :users

  validates :name, presence: true, uniqueness: true
  validates :address, presence: true, uniqueness: true
end
