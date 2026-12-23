// an unnamed block that keeps its level (it declares a net)
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter bit P = 1'b1;
  if (P) begin
    wire w;
    assign w = d[0];
    if (P) begin
      always_ff @(posedge clk) a <= w;
    end
    if (P) begin
      always_ff @(posedge clk) b <= d[1];
    end
  end
endmodule
