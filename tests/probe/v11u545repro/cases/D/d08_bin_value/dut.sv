module top (output logic [3:0] o);
  localparam logic [3:0] D = 4'b1001;
  logic [3:0] arr [3];
  always_comb arr = '{default: D};
  assign o = arr[2];
endmodule
