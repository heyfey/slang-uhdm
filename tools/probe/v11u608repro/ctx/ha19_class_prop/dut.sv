package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  class c; a_t [1:0] x; endclass
endpackage
module top; endmodule
