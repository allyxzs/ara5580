# Command-line demo for ARA 5580 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5580"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5580.summary(lang)
puts Ara5580.privacy_note(lang)
puts
puts "== Ideas =="
Ara5580::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5580.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5580.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5580.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5580::Task.new("venue", true), Ara5580::Task.new("cake")]
guests = [Ara5580::Guest.new("Ana", 1, true), Ara5580::Guest.new("Bob", 1)]
moments = [Ara5580::Moment.new("19:00", "arrival"), Ara5580::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5580.tasks_done(tasks)}/#{tasks.size} (#{Ara5580.progress(Ara5580.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5580.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5580.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5580.budget_share(195.5, guests.size)}"
puts Ara5580.retrospective(moments, lang)
puts Ara5580.welcome("Allyson", lang)
