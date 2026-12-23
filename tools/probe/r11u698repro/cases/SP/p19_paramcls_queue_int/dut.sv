class types #(type T = int);
  typedef int sv_q_t[$];
  sv_q_t q;
endclass
module top; initial begin types#(byte) p = new; end endmodule
