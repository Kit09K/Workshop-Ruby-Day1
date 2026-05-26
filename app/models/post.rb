class Post < ApplicationRecord
  belongs_to :user
  validate :cannot_edit_published_post
  private

  def cannot_edit_published_post
    return unless persisted? && published? && changed? && !published_changed?
    errors.add(:base, "Cannot edit a published post")
  end

end
