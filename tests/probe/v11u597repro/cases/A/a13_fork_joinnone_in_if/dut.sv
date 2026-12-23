module dut(input int a, output int y);
  event e;
  int g;
  task automatic f(int x);
    int r;
    r = x;
    if (r > 0) fork
      begin
      int t;
      t = r - 1;
      r = t;
      end
    join_none
    g = r;
  endtask
  initial f(a);
  assign y = g;
endmodule
