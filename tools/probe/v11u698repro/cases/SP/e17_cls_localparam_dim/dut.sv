class types;
  localparam int N = 8;
  typedef logic [N-1:0] q_t[$];
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
