package p;
  let twice(x) = x + x;
endpackage
module dut(input logic [3:0] a, output logic [3:0] y);
  import p::*;
  assign y = twice(a);
endmodule
