program automatic prg(input int a);
  int g;
  initial begin
    if (a > 0) begin
      int t;
      t = a - 1;
      g = t;
    end
  end
endprogram
module dut(input int a, output int y);
  prg pi(a);
  assign y = a;
endmodule
