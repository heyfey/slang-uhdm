module top(input int x, input logic y, output int z);
  always_comb
    if (x matches 5 &&& y) z = 0;
    else z = 2;
endmodule
