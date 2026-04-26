class Match < ApplicationRecord
    has_many :events, dependent: :destroy
    has_many :players, through: :events
end
