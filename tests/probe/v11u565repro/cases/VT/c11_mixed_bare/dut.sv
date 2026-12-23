// a $unit::T port next to a bare T port of the same typedef
typedef logic [3:0] w_t;
module dut(input w_t a, input $unit::w_t b, output w_t z, output $unit::w_t y);
  assign z = a;
  assign y = b;
endmodule
