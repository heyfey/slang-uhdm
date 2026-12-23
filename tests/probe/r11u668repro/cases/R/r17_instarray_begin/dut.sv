module sub (input logic clk, input logic d, output logic q);
  generate
    always_ff @(posedge clk) begin
      q <= d;
    end
  endgenerate
endmodule
module top (input logic clk, input logic [2:0] d, output logic [2:0] q);
  sub u [2:0] (.clk(clk), .d(d), .q(q));
endmodule
