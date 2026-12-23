package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 1'b1, default: 4'd3};
endpackage
module dut (output logic o);
  import p::*;
  assign o = P.a;
endmodule
