// a NAMED for-generate first, then an unnamed if, inside an unnamed block
module dut(input logic clk, input logic [2:0] d, output logic a, output logic [1:0] b);
  parameter bit P = 1'b1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : lp
      always_ff @(posedge clk) b[i] <= d[i+1];
    end
    if (P) begin
      always_ff @(posedge clk) a <= d[0];
    end
  end
endmodule
