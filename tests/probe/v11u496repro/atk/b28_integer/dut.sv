package p1;
  parameter integer X = {16'h1, 16'h2};
endpackage
module dut (output logic [31:0] o);
  import p1::*;
  assign o = X;
endmodule
