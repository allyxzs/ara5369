# Command-line demo for ARA 5369 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5369"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5369.summary(lang)
puts Ara5369.privacy_note(lang)
puts
puts "== Ideas =="
Ara5369::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5369.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5369.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5369.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5369::Task.new("venue", true), Ara5369::Task.new("cake")]
guests = [Ara5369::Guest.new("Ana", 1, true), Ara5369::Guest.new("Bob", 1)]
moments = [Ara5369::Moment.new("19:00", "arrival"), Ara5369::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5369.tasks_done(tasks)}/#{tasks.size} (#{Ara5369.progress(Ara5369.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5369.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5369.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5369.budget_share(195.5, guests.size)}"
puts Ara5369.retrospective(moments, lang)
puts Ara5369.welcome("Allyson", lang)
