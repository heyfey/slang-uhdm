package p;
  typedef enum logic [3:0] {A=0, B={4{1'bx}}} t_t;
endpackage
module top(); p::t_t v = p::B; endmodule
