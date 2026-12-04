// a port typed $unit:: typedef of a typedef
typedef logic [3:0] w4_t;
typedef w4_t w_t;
module dut(input $unit::w_t a, output $unit::w_t z);
  assign z = ~a;
endmodule
