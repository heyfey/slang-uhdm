module dut(input logic a, input logic b, output wire [1:0] y);
  parameter P = 1;
  parameter Q = 2;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      if (Q == 1) begin
        assign y[i] = a;
      end else begin
        if (Q == 2) begin
          and g(y[i], a, b);
        end
      end
    end
  end
endmodule
