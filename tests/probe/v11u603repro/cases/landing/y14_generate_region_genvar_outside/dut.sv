module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  genvar i;
  generate
    if (N == 0) begin assign q = d; end
    else begin
      for (i = 0; i < N; i = i + 1) begin : arr
        dff r(.clk(clk), .d(d[i]), .q(q[i]));
      end
    end
  endgenerate
endmodule
