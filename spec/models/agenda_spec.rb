require "rails_helper"

RSpec.describe Agenda, type: :model do
  it "é valido como remoto com meeting_link" do
    agenda = build(
      :agenda,
      remote: true,
      meeting_link: "https://meet.google.com/abc"
    )
    expect(agenda).to be_valid
  end

  it "é inválido como remoto sem meeting_link" do
    agenda = build(:agenda, remote: true, meeting_link: nil)
    expect(agenda).not_to be_valid
    expect(agenda.errors[:meeting_link]).to be_present
  end

  it "é inválido como presencial sem endereço" do
    agenda = build(:agenda, :in_person, address: nil)
    expect(agenda).not_to be_valid
    expect(agenda.errors[:address]).to be_present
  end
end
