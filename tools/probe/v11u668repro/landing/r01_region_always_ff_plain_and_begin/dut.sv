module top(input logic clk, input logic d, output logic q, output logic r);
  generate
    always_ff @(posedge clk) q <= d;
    always_ff @(posedge clk) begin
      r <= ~d;
    end
  endgenerate
endmodule
