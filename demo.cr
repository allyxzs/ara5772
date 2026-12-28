# Command-line demo for ARA 5772 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5772"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5772.summary(lang)
puts Ara5772.privacy_note(lang)
puts
puts "== Ideas =="
Ara5772::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5772.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5772.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5772.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5772::Task.new("venue", true), Ara5772::Task.new("cake")]
guests = [Ara5772::Guest.new("Ana", 1, true), Ara5772::Guest.new("Bob", 1)]
moments = [Ara5772::Moment.new("19:00", "arrival"), Ara5772::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5772.tasks_done(tasks)}/#{tasks.size} (#{Ara5772.progress(Ara5772.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5772.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5772.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5772.budget_share(195.5, guests.size)}"
puts Ara5772.retrospective(moments, lang)
puts Ara5772.welcome("Allyson", lang)
