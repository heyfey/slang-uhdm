module dut(input logic a, b, output wire y);
  logic v, en;
  assign v = b;
  assign en = a;
  bufif1 g(y, a, v & en);
endmodule
