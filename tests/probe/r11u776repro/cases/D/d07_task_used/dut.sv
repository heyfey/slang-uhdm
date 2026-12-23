module top(output int z);
  task automatic t(output int o, input int y = 2); o = y; endtask
  initial t(z);
endmodule
