package p;
  localparam logic [31:0] W0 = 32'd5;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t Q = '{a: 32'h5};
  parameter s_t P = Q;
endpackage
module child #(parameter logic [31:0] R = '0) ();
endmodule
module top;
  import p::*;
  child c ();
  localparam logic [31:0] L = P.a;
endmodule
