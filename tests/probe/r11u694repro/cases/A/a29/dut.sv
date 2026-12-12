package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
endpackage
module dut import p::*; (output logic o);
  localparam s_t P = '{a: 1'b1, b: 4'd3};
  assign o = P.a;
endmodule
