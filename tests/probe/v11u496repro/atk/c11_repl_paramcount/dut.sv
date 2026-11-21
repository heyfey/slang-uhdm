package p1;
  parameter int N = 3;
  parameter logic [2:0] X = {N{1'b1}};
endpackage
module dut (output logic [2:0] o);
  import p1::*;
  assign o = X;
endmodule
