package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module dut import p1::*; #(parameter logic [3:0] P = X) (output logic [3:0] q);
  assign q = P;
endmodule
