import os
A = {
 'c01_byte_signed': 'byte signed', 'c02_shortint_signed': 'shortint signed', 'c03_longint_signed': 'longint signed',
 'c04_integer_signed': 'integer signed', 'c05_integer_unsigned': 'integer unsigned', 'c06_time_unsigned': 'time unsigned',
 'c07_logic_signed_scalar': 'logic signed', 'c08_bit_signed_scalar': 'bit signed', 'c09_int_signed': 'int signed',
 'c10_bin_bound': "logic [3'b111:0]", 'c11_unsized_based': "logic ['d7:0]", 'c12_neg_bounds': 'logic [-1:-8]',
 'c13_paren_bound': 'logic [(7):0]', 'c14_two_dims_mixed': "logic [1:0][3'd3:0]", 'c15_hex_bound_signed': "logic signed [8'hF:0]",
 'c16_enum_bit_hexbound': "enum bit [4'h1:0] {A0, B0}", 'c17_reg_signed': 'reg signed [3:0]', 'c18_int_unsigned_twice': 'int unsigned',
}
for n, t in A.items():
    d = f'grid/A/{n}'; os.makedirs(d, exist_ok=True)
    extra = '  C::T y;\n' if n == 'c18_int_unsigned_twice' else ''
    open(d + '/dut.sv', 'w').write(f'class C;\n  typedef {t} T;\nendclass\nclass U;\n  C::T x;\n{extra}endclass\nmodule top;\nendmodule\n')
