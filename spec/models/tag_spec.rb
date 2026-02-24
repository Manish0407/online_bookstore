require "rails_helper"

RSpec.describe Tag, type: :model do
  describe "associations" do
    it do
      is_expected.to have_and_belong_to_many(:books)
        .join_table(:book_tags)
    end
  end

  describe "validations" do
    subject { build(:tag) }

    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_uniqueness_of(:name).case_insensitive }
  end

  describe "callbacks" do
    it "normalizes name before validation" do
      tag = Tag.create(name: "  Fiction  ")

      expect(tag.name).to eq("fiction")
    end

    it "converts name to lowercase" do
      tag = Tag.create(name: "SCIENCE")

      expect(tag.name).to eq("science")
    end

    it "strips whitespace" do
      tag = Tag.create(name: "  history  ")

      expect(tag.name).to eq("history")
    end
  end

  describe "uniqueness with normalization" do
    it "does not allow duplicate names with different casing or spaces" do
      create(:tag, name: "fiction")

      duplicate = build(:tag, name: "  FICTION  ")

      expect(duplicate).not_to be_valid
      expect(duplicate.errors[:name]).to include("has already been taken")
    end
  end
end
