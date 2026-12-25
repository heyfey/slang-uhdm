`define F function automatic logic f(input logic x); return ~x; endfunction
module top(input logic a, output logic y);
  `F
  assign y = f(a);
endmodule
