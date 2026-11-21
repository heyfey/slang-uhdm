package p1;
  parameter logic unsigned [3:0] X = {2'b10, 2'b01};
endpackage
module dut (output logic [3:0] o);
  import p1::*;
  assign o = X;
endmodule
