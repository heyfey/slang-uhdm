module dut(input int a, output int y);
  task automatic tk(input int x, output int o);
    int t;
    t = 5;
    o = t + x;
  endtask
  always_comb tk(a, y);
endmodule
