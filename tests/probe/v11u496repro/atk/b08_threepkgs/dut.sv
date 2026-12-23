package p0;
  parameter logic [1:0] A = 2'b11;
endpackage
package p2;
  parameter logic [2:0] C = 3'd5;
endpackage
package p1;
  parameter logic [1:0] B = 2'b01;
  parameter logic [6:0] X = {p0::A, B, p2::C};
endpackage
module dut (input logic [6:0] i, output logic o);
  assign o = (i == p1::X);
endmodule
