class CreateJobApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :job_applications do |t|
      t.string :name
      t.string :email
      t.string :position
      t.string :status

      t.timestamps
    end
  end
end
