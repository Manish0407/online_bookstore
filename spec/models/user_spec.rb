require "rails_helper"

RSpec.describe User, type: :model do
  describe "associations" do
    it { is_expected.to have_many(:reviews).dependent(:destroy) }
  end

  describe "devise modules" do
    it "includes default devise modules" do
      expect(User.devise_modules).to include(
        :database_authenticatable,
        :registerable,
        :recoverable,
        :rememberable,
        :validatable
      )
    end
  end

  describe "validations (devise)" do
    subject { create(:user) }

    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email).case_insensitive }

    it "is invalid without password" do
      user = build(:user, password: nil)
      expect(user).not_to be_valid
    end
  end

  describe "dependent destroy" do
    it "destroys associated reviews when user is destroyed" do
      user = create(:user)
      create(:review, user: user)

      expect { user.destroy }.to change(Review, :count).by(-1)
    end
  end
end
