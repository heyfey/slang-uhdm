module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h3 + 8'h4;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[0];
endmodule
