package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 1'b1, b: 4'd3};
endpackage
module dut import p::*; (output logic o);
  assign o = 1'b0;
endmodule
