package pk;
typedef logic [31:0] w_t;
function automatic w_t f(input w_t a);
  automatic w_t s;
  s = 32'h11111111;
  return s ^ a;
endfunction
endpackage
module m import pk::*; (input w_t a, output w_t b);
  assign b = f(a);
endmodule
module dut (input logic [31:0] a, output logic [31:0] b, output logic [31:0] c, output logic [31:0] d);
  m u0 (.a(a), .b(b));
  m u1 (.a(a), .b(c));
  m u2 (.a(a), .b(d));
endmodule
