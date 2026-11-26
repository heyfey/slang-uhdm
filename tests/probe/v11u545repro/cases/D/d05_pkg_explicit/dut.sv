package pk;
  localparam logic [7:0] D = 8'h33;
endpackage
module top (output logic [7:0] o);
  logic [7:0] arr [2];
  always_comb arr = '{default: pk::D};
  assign o = arr[1];
endmodule
