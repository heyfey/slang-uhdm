// non-ANSI ports typed $unit::T
typedef logic [3:0] w_t;
module dut(a, z);
  input $unit::w_t a;
  output $unit::w_t z;
  assign z = a + 1'b1;
endmodule
