class CreateForumPosts < ActiveRecord::Migration[8.1]
  def change
    create_table :forum_posts do |t|
      t.string :user_name
      t.text :message
      t.datetime :posted_at

      t.timestamps
    end
  end
end
