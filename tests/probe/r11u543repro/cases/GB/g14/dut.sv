// two unnamed siblings one level deeper (unnamed in unnamed)
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter bit P = 1'b1;
  if (P) begin
    if (P) begin
      if (P) begin
        always_ff @(posedge clk) a <= d[0];
      end
      if (P) begin
        always_ff @(posedge clk) b <= d[1];
      end
    end
  end
endmodule
