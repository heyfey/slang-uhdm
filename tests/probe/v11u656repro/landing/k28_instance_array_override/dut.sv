package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child #(.R(P)) c [1:0] ();
endmodule
