package q;
  typedef logic [2:0] mid_t;
  typedef logic [4:0] Big_t;
endpackage
interface chan import q::*; (input logic clk);
  typedef logic [1:0] zed_t;
  typedef logic [3:0] alpha_t;
  zed_t z;
  alpha_t al;
  mid_t mi;
  Big_t bg;
endinterface
module top (input logic clk, output logic [1:0] o);
  chan c0 (.clk(clk));
  assign o = c0.z;
endmodule
