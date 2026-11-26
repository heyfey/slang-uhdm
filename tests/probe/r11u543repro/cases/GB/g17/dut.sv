// an unnamed for-generate alone inside an unnamed block
module dut(input logic clk, input logic [1:0] d, output logic [1:0] b);
  parameter bit P = 1'b1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin
      always_ff @(posedge clk) b[i] <= d[i];
    end
  end
endmodule
