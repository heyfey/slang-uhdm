package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
  parameter logic [7:0] X2 = {X, X};
endpackage
module dut (output logic [7:0] o);
  import p1::*;
  assign o = X2;
endmodule
