package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module dut (output [7:0] o);
  localparam p::s_t X [2] = p::CC;
  assign o = X[0].a;
endmodule
module top (output [7:0] o1, o2);
  dut u1 (.o(o1));
  dut u2 (.o(o2));
endmodule
