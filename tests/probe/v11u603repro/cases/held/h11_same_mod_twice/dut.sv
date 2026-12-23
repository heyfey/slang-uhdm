module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module blk(input logic clk, input logic [1:0] d, output logic [1:0] q);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q0, output logic [1:0] q1);
  blk u0(.clk(clk), .d(d), .q(q0));
  blk u1(.clk(clk), .d(d), .q(q1));
endmodule
