class types #(type T = int);
  typedef T sv_q_t[$];
  sv_q_t q;
endclass
module top; initial begin types#(byte) p = new; end endmodule
