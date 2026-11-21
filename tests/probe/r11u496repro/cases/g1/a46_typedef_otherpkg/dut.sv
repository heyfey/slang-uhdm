package p0;
  typedef logic [3:0] t_t;
endpackage
package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter p0::t_t X = {C0, 2'b11};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i == X);
endmodule
