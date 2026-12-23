module dff(input logic clk, input logic d, output logic q);
  always_ff @(posedge clk) q <= d;
endmodule
module dut(input logic clk, input logic [1:0] d, output logic [1:0] q);
  parameter Q = 3;
  if (Q == 1) begin
    assign q[0] = d[0];
  end else begin
    dff r0(.clk(clk), .d(d[0]), .q(q[0]));
  end
  if (Q == 1) begin
    assign q[1] = d[1];
  end else if (Q == 2) begin
    assign q[1] = ~d[1];
  end else if (Q == 3) begin
    dff r1(.clk(clk), .d(d[1]), .q(q[1]));
  end
endmodule
