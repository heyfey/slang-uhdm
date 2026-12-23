// $unit::T ports with packed and unpacked dimensions
typedef logic [3:0] w_t;
module dut(input $unit::w_t [1:0] a, input $unit::w_t b [2], output $unit::w_t [1:0] z, output $unit::w_t y [2]);
  assign z = a;
  assign y = b;
endmodule
