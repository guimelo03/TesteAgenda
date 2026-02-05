FactoryBot.define do
  factory :agenda do
    association :user
    title { "Reunião" }
    scheduled_at { Time.current + 1.day }
    public { true }
    remote { true }
    meeting_link { "https://meet.google.com/abc-defg-hij" }

    trait :public do
      public { true }
    end

    trait :private do
      public { false }
    end

    trait :in_person do
      remote { false }
      meeting_link { nil }
      cep { "01001000" }
      address { "Praça da Sé - São Paulo - SP" }
      number { "100" }
      complement { "Sala 12" }
    end
  end
end
