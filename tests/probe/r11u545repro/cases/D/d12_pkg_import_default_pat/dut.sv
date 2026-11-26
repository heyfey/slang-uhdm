package p;
  localparam logic [7:0] D = 8'h3C;
endpackage
module top import p::*; (output logic [7:0] o);
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
