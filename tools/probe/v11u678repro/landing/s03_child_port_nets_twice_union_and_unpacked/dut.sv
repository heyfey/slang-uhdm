module ch #(parameter W = 2)(input logic [W:0] i, output logic [W:0] o);
  typedef struct packed { logic [W-1:0] a; logic b; } s_t;
  typedef s_t a_t;
  typedef union packed { logic [W:0] r; s_t s; } u_t;
  typedef u_t ua_t;
  typedef struct { logic [W-1:0] a; logic b; } us_t;
  typedef us_t usa_t;
  wire a_t n;
  wire ua_t un;
  wire a_t [1:0] na;
  wire a_t nu [1:0];
  usa_t uv;
  assign n = i;
  assign un = n;
  assign na = {n, n};
  assign nu[0] = n;
  assign nu[1] = na[1];
  always_comb uv = '{a: n.a, b: un.s.b};
  assign o = {uv.a, nu[1].b};
endmodule
module top(input logic [4:0] i, output logic [2:0] o0, output logic [4:0] o1);
  ch c0(.i(i[2:0]), .o(o0));
  ch #(.W(4)) c1(.i(i), .o(o1));
endmodule
