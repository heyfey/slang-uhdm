class types;
  typedef enum logic [1:0] {A, B} e_t;
  typedef e_t q_t[$];
  q_t q;
endclass
module top; initial begin types p = new; end endmodule
