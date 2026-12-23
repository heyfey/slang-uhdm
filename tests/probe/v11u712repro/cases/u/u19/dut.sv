package q;
  localparam int P = 2;
endpackage
package t;
  function logic f(input logic [7:0] x); f = x[q::P]; endfunction
endpackage
module dut (input logic [7:0] x, output logic a);
  assign a = t::f(x);
endmodule
