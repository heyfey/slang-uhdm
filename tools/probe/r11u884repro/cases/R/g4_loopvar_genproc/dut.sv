module top (input logic clk, input logic [3:0] a, output logic [1:0] b [3:0]);
  integer j;
  for (genvar i = 0; i < 2; i = i + 1) begin
    always @(posedge clk) begin
      for (j = 0; j < 4; j = j + 1)
        b[j][i] <= a[j];
    end
  end
endmodule
