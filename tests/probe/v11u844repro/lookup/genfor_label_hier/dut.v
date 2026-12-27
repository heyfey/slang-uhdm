module top(output o);
  genvar i;
  generate for (i = 0; i < 2; i = i + 1) begin : do
    wire w = 1;
  end endgenerate
  assign o = do[1].w;
endmodule
