class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    create_table :tasks, id: :uuid do |t|
      t.string :title, null: false
      t.text :description
      t.string :priority, default: 'Low'
      t.date :due_date, null: false
      t.string :status, default: 'Pending'
      t.boolean :reminder, default: false

      t.timestamps
    end
  end
end
