class SweetVendor < ApplicationRecord
  belongs_to :vendor
  belongs_to :sweet

  validates :sweet, presence: true
  validates :comment, presence: true
end