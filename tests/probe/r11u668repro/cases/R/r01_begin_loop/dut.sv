module top #(parameter N = 3) (input logic clk, input logic [N-1:0] d, output logic [N-1:0] q);
  genvar i;
  generate
    always_ff @(posedge clk) begin
      q[0] <= d[0];
    end
    for (i = 1; i < N; i++) begin : g
      always_ff @(posedge clk) q[i] <= d[i];
    end
  endgenerate
endmodule
