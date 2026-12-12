package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 1'b1, b: 4'd3};
endpackage
module sub import p::*; (output logic o);
  assign o = P.a;
endmodule
module dut (output logic [1:0] o);
  sub u0 (.o(o[0]));
  sub u1 (.o(o[1]));
endmodule
