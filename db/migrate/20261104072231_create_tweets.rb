class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :title
      t.text :about
      t.datetime :start_time
      t.string :name

      t.timestamps
    end
  end
end
