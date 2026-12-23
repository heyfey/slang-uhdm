module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module blk #(parameter P = 1)(input logic clk, input logic [1:0] d, output logic [1:0] q);
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      dff r(.clk(clk), .d(d[i]), .q(q[i]));
    end
  end
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q0, output logic [1:0] q1, output logic [1:0] q2);
  blk #(.P(1)) u0(.clk(clk), .d(d), .q(q0));
  blk #(.P(1)) u1(.clk(clk), .d(d), .q(q1));
  for (genvar k = 0; k < 1; k++) begin : w
    blk #(.P(1)) u2(.clk(clk), .d(d), .q(q2));
  end
endmodule
