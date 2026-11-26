// the non-triggering sibling declares a net
module dut(input logic clk, input logic [1:0] d, output logic a, output logic b);
  parameter bit P = 1'b1;
  if (P) begin
    if (P) begin
      always_ff @(posedge clk) a <= d[0];
    end
    if (P) begin
      wire w;
      assign w = d[1];
      always_ff @(posedge clk) b <= w;
    end
  end
endmodule
