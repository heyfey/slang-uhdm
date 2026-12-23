module top #(parameter P = 1)(input logic clk, input logic d, output logic q, output logic r);
  if (P) begin : g
    always_ff @(posedge clk) begin q <= d; end
  end
  generate
    if (P) begin : h
      always_ff @(posedge clk) begin r <= d; end
    end
  endgenerate
endmodule
