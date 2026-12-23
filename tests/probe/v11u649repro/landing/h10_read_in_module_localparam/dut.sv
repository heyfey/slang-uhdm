package p;
  parameter int W = 4 + 4;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  localparam int L = W + 1;
  assign o = L;
endmodule
