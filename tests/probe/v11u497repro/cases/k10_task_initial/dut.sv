module dut(output int y);
  int m;
  task automatic tk(input int x);
    int t;
    t = 5;
    m = t + x;
  endtask
  initial tk(1);
  assign y = m;
endmodule
