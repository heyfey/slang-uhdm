package p1;
  typedef logic [1:0][1:0] t_t;
  parameter logic [1:0] C0 = 2'b01;
  parameter t_t X = {C0, C0};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
