package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter int N = 2;
  parameter s_t CC [N] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'h4}};
endpackage
module c #(parameter int N = 1, parameter p::s_t Y [N] = '{default: '0}) (output logic [3:0] o);
  assign o = Y[0].a;
endmodule
module dut #(parameter int N = 2, parameter p::s_t X [N] = p::CC) (output logic [3:0] o, q);
  c #(.N(N), .Y(X)) u1 (.o(o));
  c #(.N(N), .Y(X)) u2 (.o(q));
endmodule
