package p1;
  parameter logic signed [7:0] X = {4'hf, 4'h0};
endpackage
module dut (output logic signed [8:0] o);
  import p1::*;
  assign o = X >>> 1;
endmodule
