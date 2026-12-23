module top (input logic clk, input logic d, output logic q);
  generate
    always_ff @(posedge clk) begin
      q <= d;
    end
  endgenerate
endmodule
