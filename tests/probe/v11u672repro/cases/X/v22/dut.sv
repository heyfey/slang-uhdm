module top(output logic o);
  logic [3:0] arr [4];
  logic [3:0] r;
  always_comb r = arr.sum() with (item.index[1:0] == 2'd1 ? item : 4'h0);
  assign o = ^r;
endmodule
