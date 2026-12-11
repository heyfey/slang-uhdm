package p;
  localparam int W = 6;
endpackage
module dut (input logic [23:0] a, output logic [23:0] o);
  import p::*;
  assign o = {<<W{a}};
endmodule
