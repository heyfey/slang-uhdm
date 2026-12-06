module automatic dut(input int a, output int y);
  int g;
  initial begin
    if (a > 0) begin
      int t;
      t = a - 1;
      g = t;
    end
  end
  assign y = g;
endmodule
