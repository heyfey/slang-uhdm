module top(output [7:0] o);
  if (1) begin : g
    localparam A0 = ~3'b010;
    assign o = A0;
  end
endmodule
