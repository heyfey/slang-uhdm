import os, sys
root = sys.argv[1]
cells = {}
def put(k, v): cells[k] = v
# invalid-value (x/z leading digit) at the adjust: $unit read and var init
put('N/u01_unit_hz_narrow', "parameter logic [7:0] P = 8'hz5;\nmodule top(output logic [3:0] o);\n  assign o = P;\nendmodule\n")
put('N/u02_unit_h5z_narrow', "parameter logic [7:0] P = 8'h5z;\nmodule top(output logic [3:0] o);\n  assign o = P;\nendmodule\n")
put('N/u03_unit_hz_wide', "parameter logic [7:0] P = 8'hz5;\nmodule top(output logic [15:0] o);\n  assign o = P;\nendmodule\n")
put('N/u04_unit_h5z_wide', "parameter logic [7:0] P = 8'h5z;\nmodule top(output logic [15:0] o);\n  assign o = P;\nendmodule\n")
put('N/u05_unit_bx_narrow', "parameter logic [3:0] P = 4'bx01z;\nmodule top(output logic [1:0] o);\n  assign o = P;\nendmodule\n")
put('N/u06_unit_b1x_narrow', "parameter logic [3:0] P = 4'b1x0z;\nmodule top(output logic [1:0] o);\n  assign o = P;\nendmodule\n")
put('N/u07_unit_ox_narrow', "parameter logic [8:0] P = 9'ox12;\nmodule top(output logic [3:0] o);\n  assign o = P;\nendmodule\n")
put('N/u08_unit_hx_lp', "parameter logic [7:0] P = 8'hx5;\nmodule top(output logic [15:0] o);\n  localparam logic [3:0] L = P;\n  assign o = L;\nendmodule\n")
put('N/u09_unit_h_narrow_ctl', "parameter logic [7:0] P = 8'h35;\nmodule top(output logic [3:0] o);\n  assign o = P;\nendmodule\n")
H = 'module top(input logic [15:0] t, output logic [15:0] y);\n'
for n, ty, l in [('v01_hz_narrow','logic [3:0]',"8'hz2"),('v02_h2z_narrow','logic [3:0]',"8'h2z"),('v03_hz_wide','logic [11:0]',"8'hz2"),
                 ('v04_h2z_wide','logic [11:0]',"8'h2z"),('v05_bx_narrow','logic [3:0]',"8'bx100_0010"),('v06_b1x_narrow','logic [3:0]',"8'b1x00_0010"),
                 ('v07_ox_narrow','logic [3:0]',"9'ox02"),('v08_hz_int','int',"8'hz2"),('v09_hx_unsized','logic [3:0]',"'hx2"),
                 ('v10_h_ctl','logic [3:0]',"8'h22")]:
    put('N/' + n, H + '  %s x = %s;\n  assign y = x ^ t;\nendmodule\n' % (ty, l))
# wide source ($unit 65 bits) against 64
put('W/w01_unit_64', "parameter logic [63:0] P = 8'hA5;\nmodule top(output logic [31:0] o);\n  assign o = P;\nendmodule\n")
put('W/w02_unit_65', "parameter logic [64:0] P = 8'hA5;\nmodule top(output logic [31:0] o);\n  assign o = P;\nendmodule\n")
put('W/w03_unit_65_bin', "parameter logic [64:0] P = 4'b1010;\nmodule top(output logic [31:0] o);\n  assign o = P;\nendmodule\n")
put('W/w04_unit_64_bin', "parameter logic [63:0] P = 4'b1010;\nmodule top(output logic [31:0] o);\n  assign o = P;\nendmodule\n")
put('W/w05_unit_65_lhs65', "parameter logic [64:0] P = 8'hA5;\nmodule top(output logic [64:0] o);\n  assign o = P;\nendmodule\n")
put('W/w06_unit_65_lp', "parameter logic [64:0] P = 8'hA5;\nmodule top(output logic [31:0] o);\n  localparam int L = P;\n  assign o = L;\nendmodule\n")
# localparam of another width than the $unit parameter
U8 = "parameter logic [7:0] P = 8'hA5;\n"
for n, t in [('l01_same','logic [7:0]'),('l02_narrow','logic [3:0]'),('l03_wide','logic [15:0]'),('l04_bit4','bit [3:0]'),('l05_int','int'),('l06_byte','byte')]:
    put('L/' + n, U8 + 'module top(output logic [15:0] o);\n  localparam %s L = P;\n  assign o = L;\nendmodule\n' % t)
B4 = "parameter logic [3:0] P = 4'b1010;\n"
for n, t in [('l07_bin_same','logic [3:0]'),('l08_bin_narrow','logic [1:0]'),('l09_bin_wide','logic [7:0]'),('l10_bin_int','int')]:
    put('L/' + n, B4 + 'module top(output logic [15:0] o);\n  localparam %s L = P;\n  assign o = L;\nendmodule\n' % t)
D = "parameter int P = 'd5;\n"
for n, t in [('l11_dec_narrow','logic [3:0]'),('l12_dec_wide','logic [63:0]')]:
    put('L/' + n, D + 'module top(output logic [15:0] o);\n  localparam %s L = P;\n  assign o = L;\nendmodule\n' % t)
# range query: place of the queried variable
Q = 'module top(output logic [31:0] q);\n'
put('P/p01_mod_var', Q + '  logic [9:4] arr;\n  assign q = $left(arr);\nendmodule\n')
put('P/p02_pkg_var', 'package pk;\n  logic [9:4] arr;\nendpackage\n' + Q + '  assign q = $left(pk::arr);\nendmodule\n')
put('P/p03_pkg_import', 'package pk;\n  logic [9:4] arr;\nendpackage\n' + Q + '  import pk::*;\n  assign q = $left(arr);\nendmodule\n')
put('P/p04_unit_var', 'logic [9:4] arr;\n' + Q + '  assign q = $left(arr);\nendmodule\n')
put('P/p05_pkg_net', 'package pk;\n  wire [9:4] arr;\nendpackage\n' + Q + '  assign q = $left(pk::arr);\nendmodule\n')
# var-init shared by a whole read
put('S/s01_int_hex_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  int x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s02_int_hex_read_expr', 'module top(input logic [15:0] t, output logic [3:0] y);\n  int x = 8\'h3;\n  assign y = x ^ t;\nendmodule\n')
put('S/s03_logic_hex_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  logic [7:0] x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s04_int_hex_read_whole_wide', 'module top(input logic [15:0] t, output logic [63:0] y);\n  int x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s05_integer_hex_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  integer x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s06_int_hex_written', 'module top(input logic clk, input logic [15:0] t, output logic [3:0] y);\n  int x = 8\'h3;\n  always_ff @(posedge clk) x <= t;\n  assign y = x;\nendmodule\n')
put('S/s07_int_hex_read_comb', 'module top(input logic [15:0] t, output logic [3:0] y);\n  int x = 8\'h3;\n  always_comb y = x;\nendmodule\n')
put('S/s08_byte_hex_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  byte x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s09_shortint_hex_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  shortint x = 8\'h3;\n  assign y = x;\nendmodule\n')
put('S/s10_int_bin_read_whole', 'module top(input logic [15:0] t, output logic [3:0] y);\n  int x = 8\'b11;\n  assign y = x;\nendmodule\n')
for k, v in cells.items():
    d = os.path.join(root, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
print(len(cells))
