module top (input logic [7:0] x, output logic [7:0] o);
  localparam logic [7:0] D = 8'h0F;
  logic [7:0] arr [2];
  always_comb arr = '{default: D & x};
  assign o = arr[1];
endmodule
