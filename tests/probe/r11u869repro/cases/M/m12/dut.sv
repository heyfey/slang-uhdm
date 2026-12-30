module top(input int x, output int z);
  int w;
  always_comb begin
    w = x matches 5 ? 1 : 3;
    z = w;
  end
endmodule
