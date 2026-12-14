package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
  parameter s_t CU [2] = '{'{a: 1, b: 2}, '{a: 3, b: 4}};
  parameter s_t CP [2] = '{'{8'h1, 8'h2}, '{8'h3, 8'h4}};
  parameter s_t CB [2] = '{'{b: 8'h2, a: 8'h1}, '{b: 8'h4, a: 8'h3}};
  parameter s_t CD [2] = '{'{a: 8'b1010, b: 8'd2}, '{a: 8'o3, b: 8'sh4}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output [7:0] o);
  assign o = X[0].a;
endmodule
module top (output [7:0] o1, o2);
  dut u1 (.o(o1));
  dut #(.X('{'{a: 8'h5, b: 8'h6}, '{a: 8'h7, b: 8'h8}})) u2 (.o(o2));
endmodule
