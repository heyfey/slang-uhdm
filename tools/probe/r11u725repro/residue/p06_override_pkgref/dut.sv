package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
  parameter s_t CD [2] = '{'{a: 8'h5, b: 8'h6}, '{a: 8'h7, b: 8'h8}};
endpackage
module dut import p::*; #(parameter s_t CC [2] = p::CD) (output [7:0] o);
  assign o = 8'h0;
endmodule
module top (output [7:0] o1, o2, o3);
  dut u1 (.o(o1));
  dut #(.CC(p::CC)) u2 (.o(o2));
  dut #(.CC('{'{a: 8'h9, b: 8'h9}, '{a: 8'h9, b: 8'h9}})) u3 (.o(o3));
endmodule
