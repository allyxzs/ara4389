# Command-line demo for ARA 4389 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4389"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4389.summary(lang)
puts Ara4389.privacy_note(lang)
puts
puts "== Ideas =="
Ara4389::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4389.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4389.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4389.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4389::Task.new("venue", true), Ara4389::Task.new("cake")]
guests = [Ara4389::Guest.new("Ana", 1, true), Ara4389::Guest.new("Bob", 1)]
moments = [Ara4389::Moment.new("19:00", "arrival"), Ara4389::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4389.tasks_done(tasks)}/#{tasks.size} (#{Ara4389.progress(Ara4389.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4389.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4389.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4389.budget_share(195.5, guests.size)}"
puts Ara4389.retrospective(moments, lang)
puts Ara4389.welcome("Allyson", lang)
