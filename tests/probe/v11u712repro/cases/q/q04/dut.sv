package q;
  localparam int P = 3;
endpackage
package t;
  function logic [7:0] f(input logic [7:0] x); f = x << q::P; endfunction
endpackage
module dut (input logic [7:0] x, output logic [7:0] a);
  assign a = t::f(x);
endmodule
