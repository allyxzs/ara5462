# Command-line demo for ARA 5462 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5462"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5462.summary(lang)
puts Ara5462.privacy_note(lang)
puts
puts "== Ideas =="
Ara5462::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5462.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5462.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5462.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5462::Task.new("venue", true), Ara5462::Task.new("cake")]
guests = [Ara5462::Guest.new("Ana", 1, true), Ara5462::Guest.new("Bob", 1)]
moments = [Ara5462::Moment.new("19:00", "arrival"), Ara5462::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5462.tasks_done(tasks)}/#{tasks.size} (#{Ara5462.progress(Ara5462.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5462.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5462.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5462.budget_share(195.5, guests.size)}"
puts Ara5462.retrospective(moments, lang)
puts Ara5462.welcome("Allyson", lang)
