class types #(int W = 4);
  typedef int sv_q_t[$];
  sv_q_t q;
endclass
module top; initial begin types#(8) p = new; end endmodule
