package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [3] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}, '{a: 8'h5, b: 8'h6}};
endpackage
module dut #(parameter p::s_t X [3] = p::CC) (output [7:0] o, q, r);
  assign o = X[2].b;
  assign q = X[0].b;
  assign r = X[2].b;
endmodule
