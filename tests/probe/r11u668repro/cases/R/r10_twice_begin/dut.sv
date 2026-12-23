module sub (input logic clk, input logic d, output logic q);
  generate
    always_ff @(posedge clk) begin
      q <= d;
    end
  endgenerate
endmodule
module top (input logic clk, input logic [1:0] d, output logic [1:0] q);
  sub u0 (.clk(clk), .d(d[0]), .q(q[0]));
  sub u1 (.clk(clk), .d(d[1]), .q(q[1]));
endmodule
