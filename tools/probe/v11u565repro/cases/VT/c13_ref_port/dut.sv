// a ref port typed $unit::T on a module
typedef logic [3:0] w_t;
module c(ref $unit::w_t r);
  initial r = 4'h1;
endmodule
module dut;
  $unit::w_t v;
  c u(.r(v));
endmodule
