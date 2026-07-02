class CreateScreeningTasks < ActiveRecord::Migration[8.1]
  def change
    create_table :screening_tasks do |t|
      t.string :external_id
      t.string :tool
      t.string :status
      t.integer :attempts
      t.text :payload
      t.text :result

      t.timestamps
    end
  end
end
