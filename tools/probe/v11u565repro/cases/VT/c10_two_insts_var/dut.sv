// a $unit::T port and body variable in a module instantiated twice
typedef logic [3:0] w_t;
module c(input $unit::w_t a, output $unit::w_t z);
  $unit::w_t r;
  assign r = a;
  assign z = r;
endmodule
module dut(input logic [3:0] a, output logic [3:0] z, output logic [3:0] y);
  c u1(.a(a), .z(z));
  c u2(.a(~a), .z(y));
endmodule
