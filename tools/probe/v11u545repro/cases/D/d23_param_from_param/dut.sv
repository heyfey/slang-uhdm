module top (output logic [7:0] o);
  localparam logic [7:0] B = 8'h0F;
  localparam logic [7:0] D = B;
  logic [7:0] arr [2];
  always_comb arr = '{default: D};
  assign o = arr[1];
endmodule
