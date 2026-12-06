module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic d, output logic [1:0] q);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : g
      wire w;
      dff r0(.clk(clk), .d(d), .q(w));
      dff r1(.clk(clk), .d(w), .q(q[i]));
    end
  end
endmodule
