module top(output [7:0] o);
  if (1) begin : g
    wire [3:0] w;
    assign w = 6'h2e;
  end
  assign o = g.w;
endmodule
