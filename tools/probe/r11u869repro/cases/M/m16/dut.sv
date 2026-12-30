module top(input int x, output int z [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign z[i] = x matches .v ? i : 2;
  end
endmodule
