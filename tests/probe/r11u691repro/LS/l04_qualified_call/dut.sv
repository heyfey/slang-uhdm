package pk;
typedef logic [31:0] w_t;
function automatic w_t f(input w_t a);
  automatic w_t s;
  s = 32'h11111111;
  return s ^ a;
endfunction
endpackage
module dut (input logic [31:0] a, output logic [31:0] b);
  assign b = pk::f(a);
endmodule
