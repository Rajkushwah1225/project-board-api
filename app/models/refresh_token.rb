require "digest"

class RefreshToken < ApplicationRecord
  belongs_to :user

  EXPIRATION_DAYS = 14

  validates :token_digest, presence: true, uniqueness: true
  validates :expires_at, presence: true

  def self.generate_token
    SecureRandom.hex(64)
  end

  def self.create_for(user, raw_token)
    create!(
      user: user,
      token_digest: digest(raw_token),
      expires_at: EXPIRATION_DAYS.days.from_now
    )
  end

  def self.find_by_token(raw_token)
    return nil if raw_token.blank?

    find_by(token_digest: digest(raw_token))
  end

  def revoke!
    update!(revoked: true, revoked_at: Time.current)
  end

  def active?
    !revoked? && expires_at > Time.current
  end

  def self.digest(raw_token)
    Digest::SHA256.hexdigest(raw_token.to_s)
  end
end
