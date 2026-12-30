module top(input int x, output int z);
  always_comb
    if (x matches .v) z = 0;
    else z = 2;
endmodule
