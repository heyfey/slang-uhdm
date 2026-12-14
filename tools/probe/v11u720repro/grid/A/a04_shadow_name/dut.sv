package q;
  typedef logic [2:0] mid_t;
  typedef logic [4:0] dup_t;
endpackage
interface chan import q::*; (input logic clk);
  typedef logic [1:0] dup_t;
  typedef logic [3:0] alpha_t;
  dup_t d;
  alpha_t al;
  mid_t mi;
endinterface
module top (input logic clk, output logic [1:0] o);
  chan c0 (.clk(clk));
  assign o = c0.d;
endmodule
