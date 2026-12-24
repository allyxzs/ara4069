# Command-line demo for ARA 4069 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4069"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4069.summary(lang)
puts Ara4069.privacy_note(lang)
puts
puts "== Ideas =="
Ara4069::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4069.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4069.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4069.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4069::Task.new("venue", true), Ara4069::Task.new("cake")]
guests = [Ara4069::Guest.new("Ana", 1, true), Ara4069::Guest.new("Bob", 1)]
moments = [Ara4069::Moment.new("19:00", "arrival"), Ara4069::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4069.tasks_done(tasks)}/#{tasks.size} (#{Ara4069.progress(Ara4069.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4069.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4069.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4069.budget_share(195.5, guests.size)}"
puts Ara4069.retrospective(moments, lang)
puts Ara4069.welcome("Allyson", lang)
