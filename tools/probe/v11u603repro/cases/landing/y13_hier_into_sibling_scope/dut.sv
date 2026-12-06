module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < N; i++) begin : arr
      logic t;
      assign t = d[i];
    end
    for (genvar i = 0; i < N; i++) begin : out
      dff r(.clk(clk), .d(arr[i].t), .q(q[i]));
    end
  end
endmodule
