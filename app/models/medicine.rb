class Medicine < ApplicationRecord
  belongs_to :user, optional: true
  validates :medicine_name, presence: true
end
