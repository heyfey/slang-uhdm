package p;
  typedef struct packed { logic a; logic [3:0] b; } s_t;
  parameter s_t P = '{a: 1'b1, b: 4'd3};
endpackage
package q;
  import p::*;
  parameter s_t R = P;
  parameter s_t S = '{a: 1'b0, b: 4'd1};
endpackage
module dut import q::*; (output logic o);
  assign o = S.a ^ R.a;
endmodule
