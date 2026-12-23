module dut(input int a, output int y);
  int r;
  initial begin
    r = a;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
  end
endmodule
