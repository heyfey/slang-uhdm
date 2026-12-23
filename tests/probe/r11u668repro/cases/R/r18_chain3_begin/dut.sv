module leaf (input logic clk, input logic d, output logic q);
  generate
    always_ff @(posedge clk) begin
      q <= d;
    end
  endgenerate
endmodule
module mid (input logic clk, input logic d, output logic q);
  leaf l (.clk(clk), .d(d), .q(q));
endmodule
module top (input logic clk, input logic d, output logic q);
  mid m (.clk(clk), .d(d), .q(q));
endmodule
