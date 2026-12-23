package p;
  typedef struct packed { logic [31:0] a; } b_t;
  typedef struct packed { b_t b; } s_t;
  parameter s_t P = '{b: '{a: 5}};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
