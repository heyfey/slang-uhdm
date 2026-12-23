package p0;
  parameter logic [1:0] XX = 2'bx1;
endpackage
package p1;
  parameter logic [3:0] X = {p0::XX, 2'b01};
endpackage
module dut (input logic [3:0] i, output logic o);
  assign o = (i === p1::X);
endmodule
