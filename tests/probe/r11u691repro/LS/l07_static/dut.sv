package pk;
typedef logic [31:0] w_t;
function w_t f(input w_t a);
  w_t s;
  s = 5;
  return s ^ a;
endfunction
endpackage
module dut import pk::*; (input w_t a, output w_t b);
  assign b = f(a);
endmodule
