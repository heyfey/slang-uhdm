class types #(int W = 4);
  typedef logic [W-1:0] q_t[$];
  q_t q;
endclass
module top; initial begin types#(8) p = new; end endmodule
