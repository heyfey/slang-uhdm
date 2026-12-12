class types;
  typedef logic [7:0] e_t;
  typedef logic [7:0] q_t[int];
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
