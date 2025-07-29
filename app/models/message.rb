class Message < ApplicationRecord
  validates :content, presence: true, unless: -> { file.attached? }

  belongs_to :user
  has_one_attached :file

  after_create_commit do
    broadcast_append_to "chat", target: "messages"
  end
end
