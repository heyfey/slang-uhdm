program prg(input int a);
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
  initial f(a);
endprogram
module dut(input int a, output int y);
  prg pi(a);
  assign y = a;
endmodule
