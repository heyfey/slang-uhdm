module dut(input logic a, b, output wire y);
  wire en = a;
  wire w;
  assign w = b;
  bufif1 g(y, a, w & en);
endmodule
