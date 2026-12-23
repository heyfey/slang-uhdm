package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P [3] = '{'{a: 1, b: 3}, '{a: 0, b: 'h2}, '{a: '1, b: 4'b0101}};
endpackage
module dut import p::*; (input logic [1:0] i, output logic o);
  assign o = P[i].a;
endmodule
