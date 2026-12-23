module sub (input logic clk, input logic d, output logic q);
  generate
    always_ff @(posedge clk) begin
      q <= d;
    end
  endgenerate
endmodule
module top (input logic clk, input logic [2:0] d, output logic [2:0] q);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.clk(clk), .d(d[i]), .q(q[i]));
  end
endmodule
