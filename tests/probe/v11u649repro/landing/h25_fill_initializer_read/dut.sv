package p;
  parameter logic [7:0] W = '1;
endpackage
module dut(output logic [7:0] o);
  import p::*;
  assign o = W;
endmodule
