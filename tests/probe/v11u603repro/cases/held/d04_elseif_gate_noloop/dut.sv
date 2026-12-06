module dut(input logic a, input logic b, output wire y);
  parameter Q = 2;
  if (Q == 1) begin
    assign y = a;
  end else if (Q == 2) begin
    and g(y, a, b);
  end
endmodule
