require "spec"
require "../src/ara5648"

describe Ara5648 do
  it "identifies itself in three languages" do
    Ara5648.summary("en").should contain("ARA 5648")
    Ara5648.summary("pt").should contain("ARA 5648")
    Ara5648.summary("es").should contain("ARA 5648")
  end

  it "has ideas in EN, PT and ES" do
    Ara5648::IDEAS.size.should eq(4)
    Ara5648::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5648.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5648::Task.new("a", true), Ara5648::Task.new("b")]
    Ara5648.tasks_done(tasks).should eq(1)
    guests = [Ara5648::Guest.new("Ana", 1, true), Ara5648::Guest.new("Bob", 2)]
    Ara5648.confirmed_count(guests).should eq(1)
    Ara5648.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5648.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5648::Moment.new("20:00", "toast"), Ara5648::Moment.new("19:00", "arrival")]
    Ara5648.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5648.search_ideas("", "en").size.should eq(4)
    Ara5648.privacy_note("en").should contain("device")
    Ara5648.privacy_note("pt").should contain("aparelho")
    Ara5648.privacy_note("es").should contain("dispositivo")
  end
end
