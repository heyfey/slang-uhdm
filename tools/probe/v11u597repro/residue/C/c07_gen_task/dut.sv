module dut(input int a, output int y);
  int g;
  if (1) begin : gb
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
    initial f(a);
  end
  assign y = g;
endmodule
