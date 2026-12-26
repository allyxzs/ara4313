# Command-line demo for ARA 4313 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4313"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4313.summary(lang)
puts Ara4313.privacy_note(lang)
puts
puts "== Ideas =="
Ara4313::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4313.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4313.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4313.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4313::Task.new("venue", true), Ara4313::Task.new("cake")]
guests = [Ara4313::Guest.new("Ana", 1, true), Ara4313::Guest.new("Bob", 1)]
moments = [Ara4313::Moment.new("19:00", "arrival"), Ara4313::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4313.tasks_done(tasks)}/#{tasks.size} (#{Ara4313.progress(Ara4313.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4313.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4313.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4313.budget_share(195.5, guests.size)}"
puts Ara4313.retrospective(moments, lang)
puts Ara4313.welcome("Allyson", lang)
