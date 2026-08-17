class ReplaceSweetsVendorsWithSweetVendors < ActiveRecord::Migration[7.1]
  def change
    drop_table :sweets_vendors

    create_table :sweet_vendors do |t|
      t.references :vendor, null: false, foreign_key: true
      t.references :sweet, null: false, foreign_key: true
      t.text :comment

      t.timestamps
    end
  end
end
