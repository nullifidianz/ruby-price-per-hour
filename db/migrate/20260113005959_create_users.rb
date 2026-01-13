class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.decimal :hourly_rate
      t.decimal :hours_per_day

      t.timestamps
    end
  end
end
