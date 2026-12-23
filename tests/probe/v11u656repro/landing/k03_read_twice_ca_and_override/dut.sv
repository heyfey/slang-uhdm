package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top(output logic [31:0] o);
  import p::*;
  assign o = P.a;
  child #(.R(P)) c ();
endmodule
