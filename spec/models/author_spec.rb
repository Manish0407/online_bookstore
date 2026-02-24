require "rails_helper"

RSpec.describe Author, type: :model do
  describe "associations" do
    it do
      is_expected.to have_and_belong_to_many(:books)
        .join_table(:book_authors)
    end
  end

  describe "validations" do
    subject { build(:author) }

    it { is_expected.to validate_presence_of(:name) }

    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }

    it "validates email format" do
      author = build(:author, email: "invalid_email")
      expect(author).not_to be_valid
      expect(author.errors[:email]).to be_present
    end

    it "accepts valid email format" do
      author = build(:author, email: "valid@example.com")
      expect(author).to be_valid
    end
  end
end