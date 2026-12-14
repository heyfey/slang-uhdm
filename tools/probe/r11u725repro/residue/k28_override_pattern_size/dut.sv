package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output [7:0] o);
  logic [7:0] w;
  assign w = X[0].a;
  assign o = w;
endmodule
module top (output [7:0] o1, o2, o3);
  dut u1 (.o(o1));
  dut #(.X('{'{a: 8'h5, b: 8'h6}, '{a: 8'h7, b: 8'h8}})) u2 (.o(o2));
  dut #(.X(p::CC)) u3 (.o(o3));
endmodule
