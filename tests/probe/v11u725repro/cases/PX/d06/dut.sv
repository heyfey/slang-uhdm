package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
  parameter s_t S1 = '{a: 8'h5, b: 8'h6};
endpackage
module dut import p::*; #(parameter s_t CC [2] = p::CC) (output [7:0] o);
  assign o = 8'h0;
endmodule
