// a named ELSE-IF arm with two unnamed if-generates
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter int P = 2;
  if (P == 1) begin : na
    always_ff @(posedge clk) a <= d[1];
    always_ff @(posedge clk) b <= d[0];
  end else if (P == 2) begin : nb
    if (1) begin
      always_ff @(posedge clk) a <= d[0];
    end
    if (1) begin
      always_ff @(posedge clk) b <= d[1];
    end
  end
endmodule
