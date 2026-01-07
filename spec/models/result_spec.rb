# == Schema Information
#
# Table name: results
#
#  id             :integer          not null, primary key
#  position       :integer
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#  participant_id :integer          not null
#  race_id        :integer          not null
#
# Indexes
#
#  index_results_on_participant_id  (participant_id)
#  index_results_on_race_id         (race_id)
#
# Foreign Keys
#
#  participant_id  (participant_id => participants.id)
#  race_id         (race_id => races.id)
#
require 'rails_helper'

RSpec.describe Result, type: :model do
  let(:race) { create(:race, :skip_validate) }
  let(:participants) { create_list(:participant, 4) }

  describe "positions without gaps validation" do
    context "with valid sequential positions" do
      it "allows positions 1, 2, 3" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 2)
        result3 = build(:result, race: race, participant: participants[2], position: 3)
        expect(result3).to be_valid
      end

      it "allows a single result with position 1" do
        result1 = build(:result, race: race, participant: participants[0], position: 1)
        expect(result1).to be_valid
      end

      it "allows result with nil position (not yet entered)" do
        result = build(:result, race: race, participant: participants[0], position: nil)
        expect(result).to be_valid
      end
    end

    context "with invalid positions (gaps)" do
      it "does not allow starting at position 2" do
        result2 = build(:result, race: race, participant: participants[0], position: 2)
        expect(result2).not_to be_valid
        expect(result2.errors[:position]).to include("Final places must be entered without gaps (expected 1, got 2)")
      end

      it "does not allow positions 1, 2, 4 (missing 3)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 2)
        result4 = build(:result, race: race, participant: participants[2], position: 4)
        expect(result4).not_to be_valid
        expect(result4.errors[:position]).to include("Final places must be entered without gaps (expected 3, got 4)")
      end

      it "does not allow positions 1, 3 (missing 2)" do
        create(:result, race: race, participant: participants[0], position: 1)
        result3 = build(:result, race: race, participant: participants[1], position: 3)
        expect(result3).not_to be_valid
        expect(result3.errors[:position]).to include("Final places must be entered without gaps (expected 2, got 3)")
      end
    end

    context "with ties" do
      it "allows positions 1, 1, 3 (tie for first place)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        result3 = build(:result, race: race, participant: participants[2], position: 3)
        expect(result3).to be_valid
      end

      it "allows positions 1, 2, 2, 4 (tie for second place)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 2)
        create(:result, race: race, participant: participants[2], position: 2)
        result4 = build(:result, race: race, participant: participants[3], position: 4)
        expect(result4).to be_valid
      end

      it "allows positions 1, 1, 1, 4 (three-way tie for first place)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        create(:result, race: race, participant: participants[2], position: 1)
        result4 = build(:result, race: race, participant: participants[3], position: 4)
        expect(result4).to be_valid
      end

      it "does not allow positions 1, 1, 2 (should be 1, 1, 3 after tie)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        result2 = build(:result, race: race, participant: participants[2], position: 2)
        expect(result2).not_to be_valid
        expect(result2.errors[:position]).to include("Final places must be entered without gaps (expected 3, got 2)")
      end

      it "allows all participants to tie for first (1, 1, 1, 1)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        create(:result, race: race, participant: participants[2], position: 1)
        result4 = build(:result, race: race, participant: participants[3], position: 1)
        expect(result4).to be_valid
      end
    end

    context "multiple ties in same race" do
      let(:participants) { create_list(:participant, 6) }

      it "allows positions 1, 1, 3, 4, 4, 6 (ties at 1st and 4th)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        create(:result, race: race, participant: participants[2], position: 3)
        create(:result, race: race, participant: participants[3], position: 4)
        create(:result, race: race, participant: participants[4], position: 4)
        result6 = build(:result, race: race, participant: participants[5], position: 6)
        expect(result6).to be_valid
      end

      it "does not allow positions 1, 1, 3, 4, 4, 5 (should be 6 after tie at 4th)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 1)
        create(:result, race: race, participant: participants[2], position: 3)
        create(:result, race: race, participant: participants[3], position: 4)
        create(:result, race: race, participant: participants[4], position: 4)
        result5 = build(:result, race: race, participant: participants[5], position: 5)
        expect(result5).not_to be_valid
        expect(result5.errors[:position]).to include("Final places must be entered without gaps (expected 6, got 5)")
      end

      it "allows positions 1, 2, 2, 2, 5 (three-way tie for 2nd)" do
        create(:result, race: race, participant: participants[0], position: 1)
        create(:result, race: race, participant: participants[1], position: 2)
        create(:result, race: race, participant: participants[2], position: 2)
        create(:result, race: race, participant: participants[3], position: 2)
        result5 = build(:result, race: race, participant: participants[4], position: 5)
        expect(result5).to be_valid
      end
    end
  end
end
