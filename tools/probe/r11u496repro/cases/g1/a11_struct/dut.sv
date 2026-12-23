package p1;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter logic [1:0] C0 = 2'b01;
  parameter s_t X = {C0, C0};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
