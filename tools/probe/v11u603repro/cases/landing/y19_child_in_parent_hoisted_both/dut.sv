module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module sub #(parameter N = 2) (input logic clk, input logic [1:0] d, output logic [1:0] q);
  if (N == 0) begin assign q = d; end
  else begin
    for (genvar i = 0; i < N; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
endmodule
module dut #(parameter K = 2) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (K == 0) begin assign q = d; end
  else begin
    for (genvar j = 0; j < K; j++) begin : grp
      sub s(.clk(clk), .d(d[2*j+1:2*j]), .q(q[2*j+1:2*j]));
    end
  end
endmodule
