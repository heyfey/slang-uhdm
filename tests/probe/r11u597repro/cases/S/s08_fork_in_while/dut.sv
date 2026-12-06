module dut(input int a, output int y);
  task automatic f(int x);
    int r;
    r = x;
    while (r > 0) fork
      begin
        int t;
        t = r - 1;
        r = t;
      end
    join
  endtask
  initial f(a);
endmodule
