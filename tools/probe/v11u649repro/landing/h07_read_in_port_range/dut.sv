package p;
  parameter int W = 4 + 4;
endpackage
module dut import p::*; (output logic [W-1:0] o);
  assign o = '0;
endmodule
