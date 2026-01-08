# frozen_string_literal: true

module Lzy
  # 错误定义
  ErrorUnicode = Class.new(StandardError)

  # 常量定义
  SURROGATE_MIN = 0xD800
  SURROGATE_MAX = 0xDFFF
  UNICODE_MAX = 0x10FFFF

  # 将字符数组(rune)编码为字节数组
  def self.encode(input)
    return [] if input.empty?
    output = []

    input.each do |r|
      if r < 0x80
        output << r.chr
      elsif r < 0x4000
        output << ((r >> 7) & 0x7F).chr
        output << (0x80 | (r & 0x7F)).chr
      else
        output << ((r >> 14) & 0x3F).chr
        output << (0x80 | ((r >> 7) & 0x7F)).chr
        output << (0x80 | (r & 0x7F)).chr
      end
    end

    output.join.bytes
  end

  # 从字符串编码
  def self.encode_from_string(input)
    encode(input.codepoints)
  end

  # 从字节数组编码
  def self.encode_from_bytes(input)
    encode_from_string(input.pack('C*'))
  end

  # 验证 Unicode 有效性
  def self.valid_unicode?(r)
    (r >= 0 && r < SURROGATE_MIN) || (r > SURROGATE_MAX && r <= UNICODE_MAX)
  end

  # 解码字节数组为字符数组(rune)
  def self.decode(input)
    return [], ErrorUnicode.new("invalid unicode") if input.empty?

    # 找到第一个非 0x80 开头的字节
    start_idx = input.index { |b| (b & 0x80) == 0 }
    return [], ErrorUnicode.new("invalid unicode") if start_idx.nil?

    valid_input = input[start_idx..-1]
    return [], ErrorUnicode.new("invalid unicode") if valid_input.empty?

    output = []
    r = 0

    valid_input.each do |b|
      if (b >> 7) == 0
        # 单字节字符，处理之前累积的字符
        unless output.empty? || r.zero?
          raise ErrorUnicode.new("invalid unicode") unless valid_unicode?(r)
          output << r
        end
        r = b
      else
        # 多字节字符的后续字节
        raise ErrorUnicode.new("invalid unicode") if r > (UNICODE_MAX >> 7)
        r = (r << 7) | (b & 0x7F)
      end
    end

    # 处理最后一个字符
    raise ErrorUnicode.new("invalid unicode") unless valid_unicode?(r)
    output << r

    output
  end

  # 解码为字符串
  def self.decode_to_string(input)
    codepoints = decode(input)
    codepoints.pack('U*')
  rescue ErrorUnicode => e
    raise e
  end

  # 解码为 UTF-8 字节数组
  def self.decode_to_bytes(input)
    decode_to_string(input).bytes
  rescue ErrorUnicode => e
    raise e
  end
end