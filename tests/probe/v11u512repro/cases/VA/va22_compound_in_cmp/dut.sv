module top();
  logic [7:0] a;
  logic ok;
  always_comb ok = ((a ^= 8'hff) == 8'h0);
endmodule
