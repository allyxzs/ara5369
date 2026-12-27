require "spec"
require "../src/ara5369"

describe Ara5369 do
  it "identifies itself in three languages" do
    Ara5369.summary("en").should contain("ARA 5369")
    Ara5369.summary("pt").should contain("ARA 5369")
    Ara5369.summary("es").should contain("ARA 5369")
  end

  it "has ideas in EN, PT and ES" do
    Ara5369::IDEAS.size.should eq(4)
    Ara5369::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5369.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5369::Task.new("a", true), Ara5369::Task.new("b")]
    Ara5369.tasks_done(tasks).should eq(1)
    guests = [Ara5369::Guest.new("Ana", 1, true), Ara5369::Guest.new("Bob", 2)]
    Ara5369.confirmed_count(guests).should eq(1)
    Ara5369.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5369.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5369::Moment.new("20:00", "toast"), Ara5369::Moment.new("19:00", "arrival")]
    Ara5369.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5369.search_ideas("", "en").size.should eq(4)
    Ara5369.privacy_note("en").should contain("device")
    Ara5369.privacy_note("pt").should contain("aparelho")
    Ara5369.privacy_note("es").should contain("dispositivo")
  end
end
