module top(input int i, output int y);
  task automatic t(input int p, input int q = 3);
  endtask
  assign y = i;
endmodule
