module Common
  def check(ans, expected)
    print ans == expected ? "✅" : "❌"
    puts " Got #{ans}, expected #{expected}"
  end
end