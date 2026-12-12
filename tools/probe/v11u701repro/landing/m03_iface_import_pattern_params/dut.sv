package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef struct packed { s_t lo; s_t hi; logic [7:0] w; } n_t;
  localparam s_t DEF = '{a: 4'h4, b: 4'h2};
  localparam s_t ALT = '{a: 4'h6, b: 4'h3};
  localparam n_t NDEF = '{lo: '{a: 4'h1, b: 4'h2}, hi: '{a: 4'h3, b: 4'h4}, w: 8'h08};
  localparam s_t ARR [2] = '{'{a: 4'h2, b: 4'h1}, '{a: 4'h3, b: 4'h1}};
  localparam int PLAIN = 4;
endpackage
interface ifc import pk::*; #(parameter s_t P = DEF, parameter n_t Q = NDEF, parameter int K = PLAIN) ();
  logic [P.a-1:0] x;
  logic [Q.w-1:0] y;
  logic [ARR[1].a-1:0] z;
  logic [K-1:0] k;
  modport m (input x, input y, input z, input k);
  modport d (output x, output y, output z, output k);
endinterface
module leaf (ifc.m p, output logic [7:0] o);
  assign o = {4'b0, p.x[3:0]} ^ p.y[7:0] ^ {5'b0, p.z} ^ {4'b0, p.k[3:0]};
endmodule
module src (ifc.d p, input logic [7:0] v);
  assign p.x = '1;
  assign p.y = v;
  assign p.z = v[2:0];
  assign p.k = '0;
endmodule
module wrap (ifc p, output logic [7:0] o);
  leaf l (.p(p), .o(o));
endmodule
module top (input logic [7:0] v, output logic [7:0] o0, output logic [7:0] o1, output logic [7:0] o2, output logic [7:0] o3);
  ifc i0 ();
  ifc #(.P(pk::ALT)) i1 ();
  ifc #(.P('{a: 4'h5, b: 4'h0}), .K(6)) i2 ();
  src s0 (.p(i0.d), .v(v));
  src s1 (.p(i1.d), .v(v));
  src s2 (.p(i2), .v(v));
  leaf l0 (.p(i0.m), .o(o0));
  leaf l1 (.p(i1.m), .o(o1));
  leaf l2 (.p(i2), .o(o2));
  wrap w0 (.p(i0), .o(o3));
endmodule
