package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
package q;
  typedef struct packed { logic [7:0] b; } t_t;
  parameter t_t Q = '{b: 8'd3};
endpackage
module top(output logic [31:0] o, output logic [7:0] r);
  import p::*;
  import q::*;
  assign o = P.a;
  assign r = Q.b;
endmodule
