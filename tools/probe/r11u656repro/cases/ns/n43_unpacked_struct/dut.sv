package p;
  typedef struct { logic [31:0] a; } s_t;
  parameter s_t P = '{a: '0};
endpackage
module child #(parameter p::s_t R = '{a: '0}) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
