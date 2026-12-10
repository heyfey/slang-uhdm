package p;
  parameter logic signed [7:0] W = -8'sd3;
endpackage
module dut(output logic signed [7:0] o);
  import p::*;
  assign o = W;
endmodule
