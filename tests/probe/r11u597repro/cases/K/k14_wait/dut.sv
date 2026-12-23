module dut(input int a, output int y);
  task automatic f(int x);
    int r;
    r = x;
    wait (r) begin
      int t;
      t = r - 1;
      r = t;
    end
  endtask
  initial f(a);
endmodule
