package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {2'b?1, C0};
endpackage
module dut (input logic [3:0] i, output logic o);
  import p1::*;
  always_comb casez (i) X: o = 1; default: o = 0; endcase
endmodule
