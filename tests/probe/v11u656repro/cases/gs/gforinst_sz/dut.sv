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
endmodule
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    sub s ();
  end
  sub s1 ();
endmodule
