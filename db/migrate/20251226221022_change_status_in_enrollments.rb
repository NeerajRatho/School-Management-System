class ChangeStatusInEnrollments < ActiveRecord::Migration[6.1]
  def up
    remove_column :enrollments, :status
    add_column :enrollments, :status, :integer, default: 0, null: false
  end

  def down
    remove_column :enrollments, :status
    add_column :enrollments, :status, :string
  end
end
