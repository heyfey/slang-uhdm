module dut(input int a, output int y);
  event e;
  int g;
  task automatic f(int x);
    int r;
    r = x;
    while (r > 3) fork
      while (r > 2) begin
      int t;
      t = r - 1;
      r = t;
      end
    join
    g = r;
  endtask
  initial f(a);
  assign y = g;
endmodule
