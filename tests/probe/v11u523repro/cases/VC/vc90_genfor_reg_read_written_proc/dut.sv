module top(input logic clk, input logic [3:0] d, output logic [7:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    reg [3:0] r = 4'd0;
    always @(posedge clk) r <= d + i;
    assign q[i*4 +: 4] = r;
  end
endmodule
