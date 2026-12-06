module automatic dut(input int a, output int y);
  int g;
  always @(a) begin
    while (g > 0) begin
      int t;
      t = g - 1;
      g = t;
    end
  end
  assign y = g;
endmodule
