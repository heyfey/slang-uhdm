package pk;
  localparam logic [7:0] D = 8'h61;
endpackage
module top (output logic [7:0] o);
  import pk::*;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
