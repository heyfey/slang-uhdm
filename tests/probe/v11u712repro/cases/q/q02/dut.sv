package q;
  localparam int P = 2;
endpackage
package t;
  function logic [1:0] f(input logic [7:0] x); f = x[q::P +: 2]; endfunction
endpackage
module dut (input logic [7:0] x, output logic [1:0] a);
  assign a = t::f(x);
endmodule
