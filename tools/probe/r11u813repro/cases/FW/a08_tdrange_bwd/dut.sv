package b;
  localparam int K = 5;
endpackage
package a;
  typedef logic [b::K-1:0] t_t;
endpackage
module top(output a::t_t o);
  assign o = '0;
endmodule
