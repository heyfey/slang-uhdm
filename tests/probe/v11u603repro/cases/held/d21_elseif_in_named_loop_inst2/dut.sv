module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module blk(input logic clk, input logic d, output logic q);
  parameter Q = 2;
  if (Q == 1) begin
    assign q = d;
  end else if (Q == 2) begin
    dff r(.clk(clk), .d(d), .q(q));
  end
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q);
  blk b0(.clk(clk), .d(d[0]), .q(q[0]));
  blk #(.Q(1)) b1(.clk(clk), .d(d[1]), .q(q[1]));
endmodule
