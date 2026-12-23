package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b10};
endpackage
package p2;
  import p1::*;
  parameter logic [3:0] Z = X + 4'd1;
endpackage
module dut (output logic [3:0] o);
  assign o = p2::Z;
endmodule
