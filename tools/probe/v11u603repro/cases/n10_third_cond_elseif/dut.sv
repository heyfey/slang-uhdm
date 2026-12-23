module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [2:0] d, output logic [2:0] q);
  parameter Q = 2;
  if (Q == 1) begin
    assign q[0] = d[0];
  end else begin
    dff r0(.clk(clk), .d(d[0]), .q(q[0]));
  end
  if (Q == 1) begin
    assign q[1] = d[1];
  end else begin
    dff r1(.clk(clk), .d(d[1]), .q(q[1]));
  end
  if (Q == 1) begin
    assign q[2] = d[2];
  end else if (Q == 2) begin
    dff r2(.clk(clk), .d(d[2]), .q(q[2]));
  end
endmodule
