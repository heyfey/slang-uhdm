module dut(input logic a, b, c, en, output wire y);
  if (1) begin : gi
    bufif1 g(y, a, b & en);
  end
endmodule
