// three sibling unnamed if-generates inside an unnamed block
module dut(input logic clk, input logic [2:0] d, output logic a, output logic b, output logic c);
  parameter bit P = 1'b1;
  if (P) begin
    if (P) begin
      always_ff @(posedge clk) a <= d[0];
    end
    if (P) begin
      always_ff @(posedge clk) b <= d[1];
    end
    if (P) begin
      always_ff @(posedge clk) c <= d[2];
    end
  end
endmodule
