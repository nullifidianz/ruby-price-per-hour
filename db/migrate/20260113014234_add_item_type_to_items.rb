class AddItemTypeToItems < ActiveRecord::Migration[8.1]
  def change
    add_column :items, :item_type, :string, default: 'project'
  end
end
