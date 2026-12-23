module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic d, output logic q);
  parameter P = 1;
  if (P) begin
    dff r(.clk(clk), .d(d), .q(q));
  end
endmodule
