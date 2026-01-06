# == Schema Information
#
# Table name: races
#
#  id              :integer          not null, primary key
#  distance_meters :integer
#  name            :string
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
FactoryBot.define do
  factory :race do
    name { "100m dash" }
    distance_meters { 100 }

    trait :skip_validate do
      to_create { |race| race.save(validate: false) }
    end
  end
end
