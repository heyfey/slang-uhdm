package p;
  function automatic logic [7:0] f (logic [7:0] x, logic [7:0] y = '1); return x ^ y; endfunction
endpackage
module top(input logic [7:0] a, output logic [7:0] z);
  assign z = p::f(a);
endmodule
