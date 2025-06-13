class Task < ApplicationRecord
  before_create :set_uuid

  PRIORITIES = %w[Low Medium High]
  STATUSES = %w[Pending Completed]

  validates :title, presence: true
  validates :due_date, presence: true
  validates :priority, inclusion: {in: PRIORITIES}
  validates :status, inclusion: {in: STATUSES}
    
  private

  def set_uuid
    self.id = SecureRandom.uuid
  end
end
