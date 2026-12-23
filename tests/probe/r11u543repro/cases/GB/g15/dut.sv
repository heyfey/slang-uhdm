// an unnamed plain-else arm holding two unnamed if-generates
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter bit P = 1'b0;
  if (P) begin
    always_ff @(posedge clk) a <= d[1];
    always_ff @(posedge clk) b <= d[0];
  end else begin
    if (1) begin
      always_ff @(posedge clk) a <= d[0];
    end
    if (1) begin
      always_ff @(posedge clk) b <= d[1];
    end
  end
endmodule
