module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    logic [1:0] t;
    for (genvar i = 0; i < N; i++) begin : arr
      dff a(.clk(clk), .d(d[i]), .q(t[i]));
      dff b(.clk(clk), .d(t[i]), .q(q[i]));
    end
  end
endmodule
