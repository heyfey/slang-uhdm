module sub(input logic a, b, en, output wire y);
  bufif1 g(y, a, b & en);
endmodule
module dut(input logic a, b, en, output wire y1, y2);
  sub s1(a, b, en, y1);
  sub s2(b, a, en, y2);
endmodule
