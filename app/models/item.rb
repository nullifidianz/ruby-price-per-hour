class Item < ApplicationRecord
  belongs_to :user
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :item_type, inclusion: { in: %w[project purchase] }

  def required_days
    return nil if user.daily_income.zero?
    (price / user.daily_income).ceil
  end

  def project?
    item_type == "project"
  end

  def purchase?
    item_type == "purchase"
  end
end
