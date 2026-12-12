package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top (input logic clk, input logic [15:0] r, output p::sh_t o);
  always_ff @(posedge clk) o <= r;
endmodule
