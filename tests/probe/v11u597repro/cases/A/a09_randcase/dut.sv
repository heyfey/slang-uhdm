module dut(input int a, output int y);
  event e;
  int g;
  task automatic f(int x);
    int r;
    r = x;
    randcase
      1: begin
      int t;
      t = r - 1;
      r = t;
      end
      2: r = 0;
    endcase
    g = r;
  endtask
  initial f(a);
  assign y = g;
endmodule
