# Command-line demo for ARA 5235 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5235"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5235.summary(lang)
puts Ara5235.privacy_note(lang)
puts
puts "== Ideas =="
Ara5235::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5235.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5235.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5235.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5235::Task.new("venue", true), Ara5235::Task.new("cake")]
guests = [Ara5235::Guest.new("Ana", 1, true), Ara5235::Guest.new("Bob", 1)]
moments = [Ara5235::Moment.new("19:00", "arrival"), Ara5235::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5235.tasks_done(tasks)}/#{tasks.size} (#{Ara5235.progress(Ara5235.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5235.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5235.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5235.budget_share(195.5, guests.size)}"
puts Ara5235.retrospective(moments, lang)
puts Ara5235.welcome("Allyson", lang)
