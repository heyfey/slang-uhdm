package p1;
  parameter bit F = 1'b1;
  parameter logic [3:0] X = F ? {2'b01, 2'b10} : 4'h0;
endpackage
module dut (output logic [3:0] o);
  import p1::*;
  assign o = X;
endmodule
