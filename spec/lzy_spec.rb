# frozen_string_literal: true

RSpec.describe Lzy do
  describe '.encode' do
    it '编码单字节字符' do
      input = [0x41] # 'A'
      expect(described_class.encode(input)).to eq([0x41])
    end

    it '编码双字节字符' do
      input = [0x401] # 西里尔字母 Ё
      expect(described_class.encode(input)).to eq([0x08, 0x81])
    end

    it '编码三字节字符' do
      input = [0x4000] # 中日韩统一表意文字扩展A区字符
      expect(described_class.encode(input)).to eq([0x01, 0x80, 0x80])
    end
  end

  describe '.encode_from_string' do
    it '从字符串编码' do
      input = 'A'
      expect(described_class.encode_from_string(input)).to eq([0x41])
    end

    it '编码多字符字符串' do
      input = '你好'
      codepoints = input.codepoints
      expect(described_class.encode_from_string(input)).to eq(described_class.encode(codepoints))
    end
  end

  describe '.decode' do
    it '解码单字节字符' do
      input = [0x41]
      expect(described_class.decode(input)).to eq([0x41])
    end

    it '解码双字节字符' do
      input = [0x08, 0x81]
      expect(described_class.decode(input)).to eq([0x401])
    end

    it '解码三字节字符' do
      input = [0x01, 0x80, 0x80]
      expect(described_class.decode(input)).to eq([0x4000])
    end

    it '解码无效数据返回错误' do
      input = [0x80, 0x81, 0x82]
      expect { described_class.decode(input) }.to raise_error(Lzy::Encoding::ErrorUnicode)
    end
  end

  describe '.decode_to_string' do
    it '解码为字符串' do
      input = [0x41]
      expect(described_class.decode_to_string(input)).to eq('A')
    end

    it '解码多字节字符为字符串' do
      input = described_class.encode_from_string('你好')
      expect(described_class.decode_to_string(input)).to eq('你好')
    end
  end

  describe '.valid_unicode?' do
    it '验证有效 Unicode' do
      expect(described_class.valid_unicode?(0x41)).to be true
      expect(described_class.valid_unicode?(0x10FFFF)).to be true
    end

    it '验证无效 Unicode (代理区)' do
      expect(described_class.valid_unicode?(0xD800)).to be false
      expect(described_class.valid_unicode?(0xDFFF)).to be false
    end

    it '验证超出范围的 Unicode' do
      expect(described_class.valid_unicode?(0x110000)).to be false
    end
  end
end