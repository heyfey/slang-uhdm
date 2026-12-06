module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < 4; i = i + 2) begin : arr
      dff r(.clk(clk), .d(d[i] ^ d[i+1]), .q(q[i]));
      assign q[i+1] = d[i+1];
    end
  end
endmodule
