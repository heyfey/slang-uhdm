module top(output [15:0] o);
  parameter signed P = "ab";
  if (1) begin : g
    assign o = P;
  end
endmodule
