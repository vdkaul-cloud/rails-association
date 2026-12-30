class CreateActivityLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :activity_logs do |t|
      t.string :action
      t.text :description

      t.timestamps
    end
  end
end
