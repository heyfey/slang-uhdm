module top(input int i, output int y);
  task automatic t(input int p, output int r, input int q = 3);
    r = p + q;
  endtask
  always_comb t(i, y);
endmodule
