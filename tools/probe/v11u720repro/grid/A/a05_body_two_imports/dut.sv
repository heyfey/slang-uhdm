package q;
  typedef logic [2:0] mid_t;
endpackage
package r;
  typedef logic [5:0] nu_t;
  typedef logic [6:0] bb_t;
endpackage
interface chan (input logic clk);
  import q::*;
  typedef logic [1:0] omega_t;
  import r::*;
  typedef logic [3:0] cc_t;
  omega_t om;
  cc_t cc;
  mid_t mi;
  nu_t nu;
  bb_t bb;
endinterface
module top (input logic clk, output logic [1:0] o);
  chan c0 (.clk(clk));
  chan c1 (.clk(clk));
  assign o = c0.om ^ c1.om;
endmodule
