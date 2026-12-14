package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module c #(parameter p::s_t Y [2] = p::CC) (output [7:0] o);
  assign o = Y[1].b;
endmodule
module dut (output [7:0] o1, o2, o3);
  c u1 (.o(o1));
  c u2 (.o(o2));
  c #(.Y('{'{a: 8'h5, b: 8'h6}, '{a: 8'h7, b: 8'h8}})) u3 (.o(o3));
endmodule
