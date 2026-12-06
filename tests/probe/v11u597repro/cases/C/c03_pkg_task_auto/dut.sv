package p;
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
endpackage
module dut(input int a, output int y);
  initial p::f(a);
  assign y = p::g;
endmodule
