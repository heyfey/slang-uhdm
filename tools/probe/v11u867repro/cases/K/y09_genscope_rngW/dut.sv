module top(output [15:0] o);
  parameter W = 16;
  parameter [W-1:0] P = "ab";
  if (1) begin : g
    assign o = P;
  end
endmodule
