module dut(input logic a, input logic b, output wire [1:0] y);
  parameter P = 2;
  if (P == 1) begin
    assign y = 0;
  end else if (P == 2) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      and g(y[i], a, b);
    end
  end
endmodule
