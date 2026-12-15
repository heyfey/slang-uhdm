package p;
  parameter logic [4:0] D = 5'd3;
  typedef struct packed { logic [4:0] f; logic g; } s_t;
  parameter s_t S = '{f: D, g: 1'b0};
endpackage
module dut import p::*; (output s_t o);
  assign o = S;
endmodule
