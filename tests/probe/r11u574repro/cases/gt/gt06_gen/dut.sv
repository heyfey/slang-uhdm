module dut(input logic a, output wire y);
  if (1) begin : g
    bufif1 b(y, a, 1'b1);
  end
endmodule
