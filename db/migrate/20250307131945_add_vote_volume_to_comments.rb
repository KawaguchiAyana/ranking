class AddVoteVolumeToComments < ActiveRecord::Migration[7.1]
  def change
    add_column :comments, :vote_volume, :integer
  end
end
