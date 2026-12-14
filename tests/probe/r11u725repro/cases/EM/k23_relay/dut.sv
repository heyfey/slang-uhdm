package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module c #(parameter p::s_t Y [2] = '{'{a: 8'h0, b: 8'h0}, '{a: 8'h0, b: 8'h0}}) (output [7:0] o);
  assign o = Y[1].b;
endmodule
module dut #(parameter p::s_t X [2] = p::CC) (output [7:0] o, q);
  c #(.Y(X)) u (.o(o));
  assign q = X[0].a;
endmodule
