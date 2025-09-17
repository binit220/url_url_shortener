class Url < ApplicationRecord
  validates :long_url, presence: true, format: URI::regexp(%w[http https])
  validates :short_code, presence: true, uniqueness: true

  before_validation :generate_short_code, if: :new_record?
  before_validation :add_protocol_if_missing


  private

  def generate_short_code
    loop do
      self.short_code = SecureRandom.urlsafe_base64(4)[0,6]
      break unless Url.exists?(short_code: short_code)
    end
  end

  def add_protocol_if_missing
    return if long_url.blank?

    unless long_url.match?(/\Ahttps?:\/\//)
      self.long_url = "https://#{long_url}"
    end
  end
end
