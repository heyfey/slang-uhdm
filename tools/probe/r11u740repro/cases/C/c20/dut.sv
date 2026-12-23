package p;
  parameter logic [64:0] X = {1'b1, 64'(4'hA)};
endpackage
module dut import p::*; (output logic [64:0] o);
  assign o = X;
endmodule
