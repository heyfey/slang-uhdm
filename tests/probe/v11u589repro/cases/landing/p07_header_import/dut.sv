package pk;
  localparam int L = 4;
endpackage
program p import pk::*; (input logic [L-1:0] a);
endprogram
module top;
  logic [3:0] a;
  p u (a);
endmodule
