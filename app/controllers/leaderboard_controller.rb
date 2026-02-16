class LeaderboardController < ApplicationController
  def index
    @players = Player
                 .left_joins(:won_matches)
                 .group(:id)
                 .order("COUNT(matches.id) DESC")
  end
end
