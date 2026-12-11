module dut(a, b, en, y);
  input a, b, en;
  output y;
  bufif1 g(y, a, b & en);
endmodule
