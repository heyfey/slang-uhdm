package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 'h5};
endpackage
module sub;
  import p::*;
  wire [31:0] w;
  assign w = P.a;
endmodule
module top;
  if (1) begin : g
    sub s ();
  end
  sub s1 ();
  sub s2 ();
endmodule
