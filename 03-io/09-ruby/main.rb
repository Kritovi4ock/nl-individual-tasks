purchases = []
total = 0

loop do
  line = STDIN.gets or abort "Ожидается команда итог"
  break if line.strip == "итог"

  fields = line.split
  unless fields.size == 3 && fields[1..].all? { |s| s.match?(/\A[0-9]+\z/) }
    warn "Формат: товар количество цена"
    next
  end
  name, count, price = fields
  cost = count.to_i * price.to_i
  purchases << "#{name} #{cost}"
  total += cost
end

File.open("receipt.txt", "w:utf-8") do |file|
  file.puts purchases
  file.puts "Итого #{total}"
end
puts "Чек записан в receipt.txt"
