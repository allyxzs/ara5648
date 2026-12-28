# Command-line demo for ARA 5648 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5648"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5648.summary(lang)
puts Ara5648.privacy_note(lang)
puts
puts "== Ideas =="
Ara5648::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5648.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5648.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5648.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5648::Task.new("venue", true), Ara5648::Task.new("cake")]
guests = [Ara5648::Guest.new("Ana", 1, true), Ara5648::Guest.new("Bob", 1)]
moments = [Ara5648::Moment.new("19:00", "arrival"), Ara5648::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5648.tasks_done(tasks)}/#{tasks.size} (#{Ara5648.progress(Ara5648.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5648.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5648.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5648.budget_share(195.5, guests.size)}"
puts Ara5648.retrospective(moments, lang)
puts Ara5648.welcome("Allyson", lang)
