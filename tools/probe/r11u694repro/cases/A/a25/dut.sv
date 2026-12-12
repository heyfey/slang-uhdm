package p;
  parameter logic [3:0] W = 4'd3;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P [2] = '{'{a: 1'b1, b: 4'd3}, '{a: 1'b0, b: 4'd3}};
endpackage
module dut import p::*; (input logic i, output logic o);
  assign o = P[i].a;
endmodule
