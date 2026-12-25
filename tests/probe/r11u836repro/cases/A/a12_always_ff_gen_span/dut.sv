module top(input clk, input [2:0] d, output reg [2:0] q);
  for (genvar i = 0; i < 3; i++) begin : g
    (* k = 1 *)
    always_ff @(posedge clk)
      q[i] <= d[i];
  end
endmodule
