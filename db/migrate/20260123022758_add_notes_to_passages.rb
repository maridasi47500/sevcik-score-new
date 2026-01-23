class AddNotesToPassages < ActiveRecord::Migration[8.0]
  def change
    add_column :passages, :notes, :string
  end
end
