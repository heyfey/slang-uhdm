module top (output int o);
  localparam int D = 5;
  int arr [2];
  always_comb arr = '{default: D};
  assign o = arr[0];
endmodule
