# Command-line demo for ARA 4411 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4411"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4411.summary(lang)
puts Ara4411.privacy_note(lang)
puts
puts "== Ideas =="
Ara4411::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4411.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4411.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4411.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4411::Task.new("venue", true), Ara4411::Task.new("cake")]
guests = [Ara4411::Guest.new("Ana", 1, true), Ara4411::Guest.new("Bob", 1)]
moments = [Ara4411::Moment.new("19:00", "arrival"), Ara4411::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4411.tasks_done(tasks)}/#{tasks.size} (#{Ara4411.progress(Ara4411.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4411.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4411.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4411.budget_share(195.5, guests.size)}"
puts Ara4411.retrospective(moments, lang)
puts Ara4411.welcome("Allyson", lang)
