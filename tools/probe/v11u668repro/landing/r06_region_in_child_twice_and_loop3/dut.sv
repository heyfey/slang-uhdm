module child(input logic clk, input logic d, output logic q);
  generate
    always @(posedge clk) q <= d;
  endgenerate
endmodule
module top(input logic clk, input logic [4:0] d, output logic [4:0] q);
  child u0(.clk(clk), .d(d[0]), .q(q[0]));
  child u1(.clk(clk), .d(d[1]), .q(q[1]));
  for (genvar i = 2; i < 5; i++) begin : g
    child u(.clk(clk), .d(d[i]), .q(q[i]));
  end
endmodule
