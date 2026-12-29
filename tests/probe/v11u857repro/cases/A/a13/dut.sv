module top(a, y);
  input signed [3:0] a;
  wire [3:0] a;
  output [3:0] y;
  generate if (1) begin : g
    assign y = a >>> 1;
  end endgenerate
endmodule
