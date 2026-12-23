module dut(input int a, output int y);
  int z;
  task automatic tk;
    int t;
    t = a;
    z = t;
  endtask
  task automatic tio;
    input int x;
    int t;
    t = x;
    z = t;
  endtask
  initial begin tk; tio(a); end
  assign y = z;
endmodule
