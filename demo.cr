# Command-line demo for ARA 5349 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5349"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5349.summary(lang)
puts Ara5349.privacy_note(lang)
puts
puts "== Ideas =="
Ara5349::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5349.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5349.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5349.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5349::Task.new("venue", true), Ara5349::Task.new("cake")]
guests = [Ara5349::Guest.new("Ana", 1, true), Ara5349::Guest.new("Bob", 1)]
moments = [Ara5349::Moment.new("19:00", "arrival"), Ara5349::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5349.tasks_done(tasks)}/#{tasks.size} (#{Ara5349.progress(Ara5349.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5349.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5349.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5349.budget_share(195.5, guests.size)}"
puts Ara5349.retrospective(moments, lang)
puts Ara5349.welcome("Allyson", lang)
