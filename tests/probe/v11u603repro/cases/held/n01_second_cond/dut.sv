module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [3:0] d, output logic [3:0] q);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : brr
      dff r(.clk(clk), .d(d[i+2]), .q(q[i+2]));
    end
  end
endmodule
