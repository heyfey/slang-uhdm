module dut(input logic a, input logic b, output wire y);
  parameter P = 1;
  if (P) begin
    and g1(y, a, b);
  end
endmodule
