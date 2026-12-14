package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module c #(parameter p::s_t X [2] = p::CC) (output logic [7:0] o);
  assign o = X[1].b;
endmodule
module dut (output logic [7:0] o, q);
  c u0 (.o(o));
  c #(.X('{'{a: 8'h9, b: 8'hA}, '{a: 8'hB, b: 8'hC}})) u1 (.o(q));
endmodule
