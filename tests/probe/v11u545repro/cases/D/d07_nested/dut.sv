module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h55;
  logic [7:0] arr [2][2];
  always_comb arr = '{default: '{default: D}};
  assign o = arr[1][0];
endmodule
