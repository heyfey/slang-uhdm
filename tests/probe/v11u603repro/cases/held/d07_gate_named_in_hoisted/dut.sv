module dut(input logic a, input logic b, output wire y);
  parameter P = 1;
  if (P) begin
    if (P) begin : nb
      and g(y, a, b);
    end
  end
endmodule
