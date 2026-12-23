module dut(input logic a, input logic b, output wire [1:0] y);
  parameter Q = 2;
  if (Q == 1) begin
    assign y[0] = a;
  end else begin
    and g0(y[0], a, b);
  end
  if (Q == 1) begin
    assign y[1] = a;
  end else if (Q == 2) begin
    and g1(y[1], a, b);
  end
endmodule
