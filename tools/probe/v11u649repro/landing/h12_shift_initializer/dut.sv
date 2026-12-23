package p;
  parameter int unsigned W = 32'd4 << 1;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
