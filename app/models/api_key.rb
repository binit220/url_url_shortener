class ApiKey < ApplicationRecord
  ApiKey.find_or_create_by!(name: 'default') do |k|
    k.token = SecureRandom.hex(20)
  end
end
