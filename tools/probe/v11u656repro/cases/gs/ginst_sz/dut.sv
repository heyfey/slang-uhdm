package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module sub;
  import p::*;
  wire [31:0] w;
  assign w = P.a;
  child #(.R(P.a)) c ();
endmodule
module top;
  if (1) begin : g
    sub s0 ();
  end
  sub s1 ();
  sub s2 ();
endmodule
