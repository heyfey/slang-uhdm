module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut #(parameter N = 2, parameter M = 1) (input logic clk, input logic [3:0] d, output logic [3:0] q);
  if (N == 2) begin
    for (genvar i = 0; i < 2; i++) begin : lo
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end else begin
    for (genvar i = 0; i < 2; i++) begin : hi
      dff r(.clk(clk), .d(d[i+2]), .q(q[i+2]));
    end
  end
endmodule
