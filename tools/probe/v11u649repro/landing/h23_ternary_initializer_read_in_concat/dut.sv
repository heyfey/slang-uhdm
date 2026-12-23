package p;
  parameter int Q = 3;
  parameter logic [3:0] W = (Q > 2) ? 4'h5 : 4'ha;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = {W, 4'h0};
endmodule
