module dff(input clk, input [3:0] d, output logic [3:0] q);
  always_ff @(posedge clk) q <= d;
endmodule

module dut #(parameter N = 2) (input clk, input [3:0] d,
                               output [N-1:0][3:0] q);
  logic [3:0] w;
  if (N != 0) begin
    if (N > 1) begin
      dff r0(.clk(clk), .d(d), .q(q[0]));
    end
    if (N > 1) begin
      dff r1(.clk(clk), .d(d), .q(q[1]));
    end
  end
endmodule
