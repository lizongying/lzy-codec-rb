# frozen_string_literal: true

require_relative 'lib/lzy_codec'

# 示例 1: 基本编码解码
puts "=== 基本编码解码 ==="
original_str = 'Hello 世界 123'
encoded = Lzy.encode_from_string(original_str)
decoded = Lzy.decode_to_string(encoded)

puts "原始字符串: #{original_str}"
puts "编码后的字节: #{encoded.inspect}"
puts "解码后的字符串: #{decoded}"
puts "是否一致: #{original_str == decoded}"

# 示例 2: 字节数组编码解码
puts "\n=== 字节数组编码解码 ==="
original_bytes = '测试'.bytes
encoded_from_bytes = Lzy.encode_from_bytes(original_bytes)
decoded_to_bytes = Lzy.decode_to_bytes(encoded_from_bytes)
decoded_str_from_bytes = decoded_to_bytes.pack('C*')

puts "原始字节: #{original_bytes.inspect}"
puts "编码后的字节: #{encoded_from_bytes.inspect}"
puts "解码后的字节: #{decoded_to_bytes.inspect}"
puts "解码后的字符串: #{decoded_str_from_bytes}"

# 示例 3: 错误处理
puts "\n=== 错误处理 ==="
invalid_input = [0x80, 0x81, 0x82]
begin
  Lzy.decode(invalid_input)
rescue Lzy::ErrorUnicode => e
  puts "错误信息: #{e.message}" # 输出: invalid unicode
end