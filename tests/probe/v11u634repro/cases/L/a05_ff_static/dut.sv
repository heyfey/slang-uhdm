module top(input logic clk, input logic [3:0] din, output logic [3:0] q);
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_ff @(posedge clk) begin : pr
      logic tv;
      tv = din[gi];
      q[gi] <= tv;
    end
  end
endmodule
