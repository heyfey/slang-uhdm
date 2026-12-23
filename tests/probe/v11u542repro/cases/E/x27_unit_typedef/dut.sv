parameter int UD = 8;
typedef logic [$clog2(UD):0] u_t;
module dut (input u_t a, output u_t b);
  assign b = a;
endmodule
