module dut(input logic a, input logic b, output wire [1:0] y);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      if (P) begin
        and g(y[i], a, b);
      end
    end
  end
endmodule
