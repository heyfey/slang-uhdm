class C;
  task automatic f(int x);
    int r;
    r = x;
    if (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
  endtask
endclass
module dut(input int a, output int y);
  C c;
  initial begin c = new; end
  assign y = a;
endmodule
