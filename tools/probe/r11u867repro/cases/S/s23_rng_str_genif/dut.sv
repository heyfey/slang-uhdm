module top(input [4:0] i, output o);
  if (1) begin : g
    localparam [15:0] p = "ab";
    assign o = p[i];
  end
endmodule
