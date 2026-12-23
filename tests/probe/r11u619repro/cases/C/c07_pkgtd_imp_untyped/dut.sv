package p; localparam N = 1024; localparam W = $clog2(N); endpackage
package q; import p::*; typedef logic [W-1:0] t_t; endpackage
module dut import q::*; (input t_t a, output t_t o);
  assign o = a;
endmodule
