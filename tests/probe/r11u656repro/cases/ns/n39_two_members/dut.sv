package p;
  typedef struct packed { logic [15:0] a; logic [15:0] b; } s_t;
  parameter s_t P = '{a: '0, b: '1};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c ();
endmodule
