class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player"
  belongs_to :loser,  class_name: "Player"

  validate :players_cannot_be_same

  private

  def players_cannot_be_same
    errors.add(:base, "Winner and loser cannot be same") if winner_id == loser_id
  end
end
