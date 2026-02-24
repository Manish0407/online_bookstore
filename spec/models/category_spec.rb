require "rails_helper"

RSpec.describe Category, type: :model do
  describe "associations" do
    it { is_expected.to have_many(:books).dependent(:destroy) }
  end

  describe "validations" do
    subject { build(:category) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_uniqueness_of(:name) }
  end

  describe "dependent destroy" do
    it "destroys associated books when category is destroyed" do
      category = create(:category)
      create(:book, category: category)

      expect { category.destroy }.to change(Book, :count).by(-1)
    end
  end
end
