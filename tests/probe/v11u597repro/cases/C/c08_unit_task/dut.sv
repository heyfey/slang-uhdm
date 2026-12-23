int g;
task automatic f(int x);
  int r;
  r = x;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
  g = r;
endtask
module dut(input int a, output int y);
  initial f(a);
  assign y = g;
endmodule
