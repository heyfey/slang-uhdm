module dut(input int a, output int y);
  task automatic tk(input int x, output int o);
    int t;
    t = x + 1;
    o = t;
  endtask
  task tp(input int x, output int o);
    int t;
    t = x + 2;
    o = t;
  endtask
  int z;
  initial begin tk(a, z); tp(a, z); end
  assign y = z;
endmodule
