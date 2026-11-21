package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module m2 (input logic [3:0] i, output logic o);
  import p1::*;
  assign o = (i != X);
endmodule
module dut (input logic [3:0] i, output logic o, output logic o2);
  import p1::*;
  assign o = (i == X);
  m2 u (.i(i), .o(o2));
endmodule
