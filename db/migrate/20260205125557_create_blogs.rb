class CreateBlogs < ActiveRecord::Migration[8.1]
  def change
    create_table :blogs do |t|
      t.text :content
      t.references :user, null: false, foreign_key: true # user_id

      t.timestamps
    end
  end
end
