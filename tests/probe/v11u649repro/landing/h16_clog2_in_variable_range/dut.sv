package p;
  parameter int W = 4 + 4;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  logic [$clog2(W)-1:0] b;
  assign b = '1;
  assign o = b;
endmodule
