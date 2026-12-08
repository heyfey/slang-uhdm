package p; localparam logic [4:0] W = 5'd8 + 5'd2; endpackage
package q; import p::*; typedef logic [W-1:0] t_t; endpackage
module dut import q::*; (input t_t a, output t_t o);
  assign o = a;
endmodule
