package p;
  parameter int IW = 4;
  typedef logic [IW-1:0] Idx;
endpackage
module dut import p::*; #(parameter Idx S = 4'h3) (output logic [3:0] o);
  assign o = S;
endmodule
